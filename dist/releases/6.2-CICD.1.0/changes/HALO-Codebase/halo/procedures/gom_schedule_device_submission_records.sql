-- liquibase formatted sql
-- changeset HALO:1764324951822 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_schedule_device_submission_records.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_schedule_device_submission_records.sql:null:5536a0585073c47d01a7b554d53c4aea998977af:create

create or replace procedure halo.gom_schedule_device_submission_records (
    p_instance_id number
) is  
 
------------------------------------------------   
-- Purpose:            This automation procedure runs on Device records (where configured) and creates submission records based on the applicable requirement records (rules)   
-- Input/Output:       p_instance_id: The ID of the workflow task instance triggering the update   
-- Changes:            1.0, 2022-07-31 PSP: HLP-2019: Created
--                     2.0, 2022-09-10 PSP: Updated return to sender logic to look at the "Submitter of report" type field  
--                     3.0, 2022-11-22 PSP: HLP-2889: Updated seriousnes check to make sure that cases with no serious information are treated as non-serious (added "or obligation.device_event_classification")
--                     3.1, 2023-01-17 PSP: HLP-3402: Updated seriousness criteria to align with new Device form fields
--                     3.2, 2023-02-07 PSP: Updated to ignore product coding, if "Ignore license is selected". In this scenario, the destination is selected as the MFR Org. ID from the MIR form 
--                     3.3, 2023-02-14 PSP: HLP-3492: Updated to prioritize the selected MAH in the Device form over the MAH in the coded product + minor performance optim.
--                     3.4, 2023-02-23 AJ:  HLP-3305: Fixed Cursor query for report format column in where clause
--                     3.5, 2023-04-16 PSP: HLP-4404: Added page_id = 27 filter on gom_process_child
--                     3.6, 2023-06-29 PSP: HLP-5540: Enabled support for coding via the map (group levels)
--                     3.7, 2024-12-19 VK:  HLP-2872: Added logic for setting the serioisness flag
 
------------------------------------------------ 

    l_devicetypeidentifier           varchar2(100) := 'Device';
    l_master_id                      number := gom_get_instance_master_id(p_instance_id);
    l_submission_id                  number;
    l_debug                          varchar2(4000);
    l_currruleisserious              number;
    l_prevruleschedulingwasserious   number;
    l_downgrade_cursor               sys_refcursor;
    l_downgrade_submission_id        number;
    l_downgrade_submission_approved  number;
    l_downgrade_in_scope             number;
    l_downgrade_flag                 number;
    l_downgrade_record               number;
    l_downgrade_duedate              date;
    l_submission_duedate             date;
    l_subm_record_locked             number;
    l_revision                       number := gom_current_prec_revision(l_master_id);
    l_wf_id                          number;
    l_existing_subm_master_id        number;
    l_existing_subm_revision         number;
    l_existing_subm_master_approved  number;
    l_existing_subm_master_nullified number;
    l_existing_subm_rule_type_id     number;
    l_existing_subm_version          number;
    l_existing_subm_initial_id       number;
    l_existingruleid                 number;
    l_prevscheduledrule              number;
    l_versionlabel                   varchar2(100);
    l_subm_master_type               number; -- Report type (ID in submission record)   
    l_temp                           number;
    l_privacy                        number;
    l_submissiondate                 date;
    l_supercriteria                  number;
    l_ruledestinationid              number;
    l_tagmatchcount                  number;
    l_fatal                          number;
    l_serious                        number;
    l_device_receipt_date            date;
    l_deatheventlabel                varchar2(50) := 'Death';
    l_publichealthlabel              varchar2(50) := 'Serious public health threat';
    l_deteriorationlabel             varchar2(100) := 'Unanticipated serious deterioration in state of health';
    l_otherlabel                     varchar2(50) := 'All other reportable incidents';
 
      
    -----------------------------------------------------------             
    -- Cursor retrieving matching rules - Overall criteria (detailed rule matching is made for each rule in the procedure main section). The cursor takes care of the overall logic (i.e. license, format and reporting destination must be available)   
    -----------------------------------------------------------             
    cursor l_submission_rules is
    select /*+ NO_STATEMENT_QUEUING */
        rep_format,
        duedate,
        workflow_id,
        scheduletargetdestination_id,
        rule_id,
        rule_title,
        groupseq,
        master_orgentity_id,
        notes,
        foreign_eu_only,
        foreign_noneu_only,
        incident_region_id,
        rule_public_health_threat,
        rule_fatal,
        rule_nonserious,
        rule_serious,
        product,
        showpiidata,
        rule_initial,
        rule_fu,
        incident_id,
        incident_revision,
        rule_territory_id,
        rule_master_type,
        incident_territory_id,
        rule_no_return_to_reg,
        rule_is_device,
        incident_sender_dest_id,
        device_event_classification,
        filterontag,
        product_master_id,
        null         original_sender, -- OBS: We need to add the original sender for a device case! 
        current_date device_receipt_date, -- OBS: We need to define for devices 
        submittertype,
        licenselogic
    from
        (
            select /*+ NO_STATEMENT_QUEUING */
                rep_format,
                duedate,
                workflow_id,
                scheduletargetdestination_id,
                rule_id,
                rule_title,
                master_orgentity_id,
                notes,
                foreign_eu_only,
                foreign_noneu_only,
                incident_region_id,
                rule_public_health_threat,
                rule_fatal,
                rule_nonserious,
                product,
                showpiidata,
                rule_initial,
                rule_fu,
                incident_id,
                incident_revision,
                rule_territory_id,
                rule_master_type,
                device_territory_id incident_territory_id,
                rule_no_return_to_reg,
                row_number()
                over(partition by rep_format, workflow_id, scheduletargetdestination_id, rule_id, duedate,
                                  rule_territory_id
                     order by
                         duedate asc
                )                   as groupseq,
                rule_is_device,
                incident_sender_dest_id,
                device_event_classification,
                filterontag,
                product_master_id,
                rule_serious,
                submittertype,
                licenselogic
            from -- Sorted to get the rule with the shortest timeline first   
                (
                    select /*+ NO_STATEMENT_QUEUING */
                        rule_report_formats.format                        rep_format, -- Reporting format - textual value in uppercase (i.e. CIOMS)   
            /* Submission due date logic */
                        case
                            when rule_details.child_num_4 = 2 then
                                current_date + rule_details.child_num_1 /* "when received from HQ" */
                            when mir.mfr_awareness_date is not null then
                                mir.mfr_awareness_date + rule_details.child_num_1
                            else
                                null
                        end                                               duedate,
                        rule_details.child_char255_9                      workflow_id, /* Workflow to start (i.e. manual/automated submission)  */  
             
            -- Destination logic - use the configured product owner, if no reporting destination is provided in the rule. 
            -- 1. use selected destination on the rule, 2. select the mah of the coded product, 3. select the mfr in the MIR case
                        nvl(rule.master_orgentity_dest_id,
                            nvl(mfr.map_org_entities_id, dev.mah_org_id)) scheduletargetdestination_id,
                        rule.master_id                                    rule_id,
                        rule.master_title                                 rule_title,
                        rule.master_orgentity_id,
                        rule_details.child_char4000_3                     notes, /* Requirement verbatim notes  */
                        rule_details.child_char255_7                      foreign_eu_only,
                        rule_details.child_char255_8                      foreign_noneu_only,
                        device_territory.region_id                        incident_region_id,
                        rule_details.child_num_16                         rule_public_health_threat,
                        rule_details.child_char255_32                     rule_fatal,
                        rule_details.child_num_3                          rule_serious,
                        rule_details.child_num_12                         rule_nonserious,
                        dev.trademark_name                                product,
                        rule_details.child_char255_35                     showpiidata,
                        rule_details.child_num_9                          rule_non_valid,
                        rule_details.child_num_5                          rule_initial,
                        rule_details.child_num_6                          rule_fu,
                        incident.master_id                                incident_id,
                        incident.revision                                 incident_revision,
                        ruleterr.territory_id                             rule_territory_id,
                        rule.master_type                                  rule_master_type,
                        rule_details.child_char255_21                     count_from_subm,
                        device_territory.territory_id                     device_territory_id,
                        rule_details.child_char255_12                     rule_no_return_to_reg,
                        case
                            when instr(rule_type.type, l_devicetypeidentifier) > 0 then
                                1
                            else
                                0
                        end                                               rule_is_device,
                        incident.master_orgentity_dest_id                 incident_sender_dest_id,
                        mir.event_classification                          device_event_classification,
                        rule_details.child_char255_40                     filterontag,
                        dev.master_id                                     product_master_id,
                        submitter.mir_reporter_details_type_id            submittertype,
                        rule_details.child_num_10                         licenselogic
					
					--Only run on specific mps - currently not used.	
                    from
                             gom_process_master incident
                        join mir_device_info                d
                        left join mpd_device dev
                        join gom_process_master             p on p.current_revision = 1
                                                     and nvl(p.master_deactivated, 0) = 0
                                                     and p.master_id = dev.master_id
                                                     and p.revision = dev.revision on d.devid_target_override = dev.halo_code on d.master_id = l_master_id
                                                                                                                                 and d.revision = l_revision 
                    
 
            -- Product index coding via map
            /* 
            from gom_process_master incident  
                JOIN MIR_DEVICE_INFO D 
                    JOIN MAP_REPORTED_DEVICE MAP 
                        JOIN MPD_PI_LINK_DEVICE L 
                            JOIN MPD_DEVICE DEV  
                                JOIN GOM_PROCESS_MASTER P ON P.CURRENT_REVISION = 1 AND nvl(p.master_deactivated, 0) = 0  
                                AND P.MASTER_ID = DEV.MASTER_ID AND P.REVISION = DEV.REVISION 
                            ON L.MPD_DEVICE_ID = DEV.MPD_DEVICE_ID 
                        ON L.MPD_PI_ID = MAP.MPD_PI_ID 
                    ON MAP.MAP_REPORTED_DEVICE_ID = D.MAP_REPORTED_DEVICE_ID 
 
                ON D.MASTER_ID = l_master_id AND D.REVISION = l_revision 
            */
            -- Rule configuration  
                        join gom_process_master             rule
                        left join gom_process_master_x_territory rt
                        left join view_territories               ruleterr on ruleterr.territory_id = rt.gxt_territory_id on rt.gxt_master_id = rule.master_id
                                                                                                              and rt.gxt_revision = rule.revision
                        join view_master_types              rule_type on rule_type.type_id = rule.master_type
                        join gom_process_child rule_details
                        join (
                            select /*+ NO_STATEMENT_QUEUING */
                                upper(lv_charval1) format,
                                lv_numval1         type_id
                            from
                                gom_lv
                            where
                                lv_refid = 700
                        )                              rule_report_formats on instr(':'
                                                       || nvl(rule_details.child_char255_14, '')
                                                       || ':',
                                                       ':'
                                                       || nvl(rule_report_formats.type_id, '')
                                                       || ':') > 0 on rule_details.child_id = rule.master_id
                                                                      and rule_details.child_revision = rule.revision   
                    -- Deactivated flag is not set on child form   
                                                                      and nvl(rule_details.child_char255_37, 0) = 0
                                                                      and rule_details.page_id = 27 /* Reg. intel */   
                -- Record is not nullified   
                                                                       on nvl(rule.master_deactivated, 0) = 0   
                -- Current rule record   
                                                                                                       and rule.current_revision = 1   
  
            ---------------------------------------------------------------------------  
            -- Join main Device details 
            ---------------------------------------------------------------------------  
                        left join mir_admin_info                 mir on mir.master_id = incident.master_id
                                                        and mir.revision = incident.revision
                        left join mir_incident                   deviceincident on deviceincident.master_id = incident.master_id
                                                                 and deviceincident.revision = incident.revision
                        left join mir_contact_info_reporter      submitter
                        left join mir_reporter_details           mfr on mfr.mir_reporter_details_id = submitter.mir_contact_info_mfr_rep_details_id
                        on submitter.master_id = deviceincident.master_id
                                                                                                                                          and
                                                                                                                                          submitter.revision = deviceincident.revision
                        left join mir_initial_reporter_info      deviceinitreporter
                        left join mir_reporter_details           d
                        left join view_territories               device_territory on device_territory.iso2char = d.country on d.mir_reporter_details_id = deviceinitreporter.mir_reporter_details_id
                        on deviceinitreporter.master_id = deviceincident.master_id
                                                                                                                                          and
                                                                                                                                          deviceinitreporter.revision = deviceincident.revision         
                                   
            ----------------------------------------  
            -- End join on Incident specific tables  
            ----------------------------------------  
                   
            --------------------------------- 
            -- Overall Reporting rule Criteria - find matching rules   
            --------------------------------- 
                    where
                            incident.master_id = l_master_id
                        and incident.revision = l_revision
                        and nvl(incident.master_deactivated, 0) = 0
                        and rule_details.child_num_29 = 1 -- Submission required 
 
            -- Territory 
                        and (                      
                ------------------------------------------  
                -- DEVICE SPECIFIC REQUIREMENTS --  
                ------------------------------------------  
                           
                    -- DOMESTIC ticked on rule and License territory equals Incident country of incidence AND equals Rule country    
                         ( rule_details.child_num_7 = 1
                                and ruleterr.territory_id = device_territory.territory_id )
                              or   
                    -- FOREIGN ticked on rule License territory equals Rule country and NOT the Incident country   
                               ( rule_details.child_num_8 = 1
                                   and ruleterr.territory_id != device_territory.territory_id ) )
                )
        )
    where
            groupseq = 1 -- Get the rule with the EARLIEST Duedate   
     
    -- Only include fully configured rules   
        and nvl(rep_format, '-') != '-'
        and nvl(workflow_id, 0) != 0
        and nvl(scheduletargetdestination_id, 0) != 0
        and rule_is_device = 1
        and ( nvl(product_master_id, 0) != 0
              or licenselogic = 2 /* Ignore license */ )
         
            
          /* Sort by shortest dueDate to schedule against rule with shortest timeline.   
            Rule ID is included to ensure that an entire rule is processed sequentially   
            - this allows us to jump to next rule, once/if rule is triggered (avoiding evaluation of every single event/product pair) */
    order by
        duedate asc,
        rule_id asc;  -- Process products according to sort order to make sure we schedule on the primary (this matters if multiple products fulfil the criteria) 
begin
    l_downgrade_in_scope := 0; -- Will be updated to 1 if the Incident is in scope for downgrade - if 1 and if a submission record is linked to an auto-rule that no longer fires, then the record is downgraded  
    -- Set the downgrade check flag on all submissions (to be able to downgrade records - if the flag is not reset, the record no longer auto-schedules and is a potential downgrade candidate (depending on seriousness, schedule type etc.))  
    -- This flag is used to skip processing of more rules for the same submission  
    -- Latest, locked/completed/submitted record only  

    update gom_process_child
    set
        child_num_10 = 1
    where
            nvl(child_num_21, 0) = 0 -- Do not flag already downgraded submissions  
        and page_id = 116 -- Submissions  
        and child_current_revision = 1
        and ( child_id ) in (
            select
                max(master_id)
            from
                     gom_process_master
                join gom_process_child on child_id = master_id
                                          and child_revision = revision
            where
                    nvl(master_deactivated, 0) = 0
                and master_parent_id = l_master_id -- All submissions on current Incident  
                and current_revision = 1
            group by
                child_num_18 /* Group on submissions with same initial submission ID (to find latest submission) */
        );  
    
    --------------------------------------------------------------------------  
    -- Loop through the rules found (Attributes in overall criteria / matching logic: Rep_Format, Duedate, Workflow_ID, scheduleTargetDestination_ID, Rule_ID, Rule_Title, GroupSeq)   
    --------------------------------------------------------------------------  
    for obligation in l_submission_rules loop   
  
       -- If rule is already run and scheduled, then skip to next   
        if obligation.rule_id = l_prevscheduledrule then
            continue;
        end if;
        gom_write_log('INFO: GOM_SCHEDULE_DEVICE_SUBMISSION_RECORDS - Scheduling check initated for rule '
                      || obligation.rule_id
                      || '. Incident: '
                      || l_master_id
                      || ' ('
                      || l_revision || ')');

        begin
            l_fatal := null;
            l_serious := null;
            l_device_receipt_date := obligation.device_receipt_date;
            l_existing_subm_version := null;
            l_existing_subm_initial_id := null;
            l_debug := 'INFO: Device: '
                       || l_master_id
                       || ' ('
                       || l_revision
                       || '). Device: '
                       || obligation.product
                       || '. Rule: '
                       || obligation.rule_id
                       || ' - '
                       || obligation.rule_title
                       || ' (Due: '
                       || obligation.duedate
                       || ') ';

            l_ruledestinationid := obligation.scheduletargetdestination_id;  
         -----------------------------------------------------------   
         -- Check for existing submission in the current Incident record matching the rule properties (destination, format, territory, workflow)   
         -- Logic details: Nullified submissions are NOT considered   
         -- The logic traverses through rules and if a mismatch is found, then "continue" is called to jump to next record to check  
         -----------------------------------------------------------   
            begin
                select
                    master_id,
                    revision,
                    master_approved_revision,
                    master_deactivated,
                    rule_type_id,
                    submissiondate,
                    master_wf_id,
                    child_num_10,
                    child_num_17,
                    child_num_18,
                    case
                        when nvl(child_num_12, 0) + nvl(child_num_13, 0) + nvl(child_num_14, 0) > 0 then
                            1
                        else
                            0
                    end,
                    child_num_20
                into
                    l_existing_subm_master_id,
                    l_existing_subm_revision,
                    l_existing_subm_master_approved,
                    l_existing_subm_master_nullified,
                    l_existing_subm_rule_type_id,
                    l_submissiondate,
                    l_wf_id,
                    l_downgrade_flag,
                    l_existing_subm_version,
                    l_existing_subm_initial_id,
                    l_prevruleschedulingwasserious,
                    l_existingruleid
                from
                    (
                        select
                            master_id,
                            revision,
                            master_approved_revision,
                            master_deactivated,
                            (
                                select
                                    rule.master_type
                                from
                                    gom_process_master rule
                                where
                                        rule.master_id = child_num_20
                                    and rule.current_revision = 1
                            )            rule_type_id,
                            row_number()
                            over(partition by master_wf_id
                                 order by
                                     child_num_17 desc
                            )            as latestsubm,
                            child_date_1 as submissiondate,
                            subm.master_wf_id,
                            sub_details.child_num_10,
                            sub_details.child_num_17,
                            sub_details.child_num_18,
                            subm.master_duedate,
                            sub_details.child_num_21,
                            sub_details.child_num_12,
                            sub_details.child_num_13,
                            sub_details.child_num_14,
                            sub_details.child_num_20
                        from
                            gom_process_master             subm
                            left join gom_process_child              sub_details on sub_details.child_id = subm.master_id
                                                                       and sub_details.child_revision = subm.revision
                            left join gom_process_master_x_territory sub_gxt on sub_gxt.gxt_master_id = subm.master_id
                                                                                and sub_gxt.gxt_revision = subm.revision
                            join gom_lv                         t on t.lv_numval1 = subm.master_type
                                             and t.lv_numval2 = subm.master_wf_id
                                             and t.lv_refid = 10 -- Master types   
                        where
                                subm.master_wf_id = obligation.workflow_id
                            and subm.master_orgentity_dest_id = l_ruledestinationid
                            and subm.master_parent_id = l_master_id
                            and upper(t.lv_charval1) = obligation.rep_format
                            and subm.current_revision = 1
                            and obligation.rule_territory_id = sub_gxt.gxt_territory_id
                            and nvl(subm.master_deactivated, 0) = 0
                            and ( obligation.rule_master_type = (
                                select
                                    rule.master_type
                                from
                                    gom_process_master rule
                                where
                                        rule.master_id = child_num_20
                                    and rule.current_revision = 1
                            )
                                  or (
                                select
                                    rule.master_type
                                from
                                    gom_process_master rule
                                where
                                        rule.master_id = child_num_20
                                    and rule.current_revision = 1
                            ) is null )
                    )
                where
                        latestsubm = 1
                    and rownum = 1;  
           
         -- If the submission record in scope of the rule is already re-scheduled - or is a normal submission (not downgrade) which is now marked for downgrade - then jump to next rule (we do not want to perform more scheduling actions as it is already done for the rule with the shortest timeline - for downgrade it is handled at the end of the proc.)  
                if nvl(l_downgrade_flag, 0) = 0 then
                    gom_write_log('INFO: GOM_SCHEDULE_DEVICE_SUBMISSION_RECORDS: '
                                  || l_master_id
                                  || ' Rule: '
                                  || obligation.rule_id
                                  || '. Skip as submission '
                                  || l_existing_subm_master_id || ' is already rescheduled');

                    continue; -- Next!  
                end if;

            exception
                when no_data_found then -- No existing submission record for this destination/Format / multiple records found  
                    l_debug := l_debug
                               || '. '
                               || 'No unique, existing submission record found'
                               || '. ';
                    l_existing_subm_master_id := null;
                    l_existing_subm_revision := null;
                    l_existing_subm_master_approved := null;
                    l_existing_subm_master_nullified := null;
                    l_existing_subm_rule_type_id := null;
                    l_submissiondate := null;
                    l_wf_id := null;
                    l_downgrade_flag := 0;
            end;   
           
         -- Lookup the report format in the target workflow (looked up on the name of the report - i.e. "MIR")  
            begin
                select
                    lv_numval1
                into l_subm_master_type
                from
                    gom_lv
                where
                        lv_refid = 10 -- Master type list   
                    and upper(lv_charval1) = obligation.rep_format
                    and lv_numval2 = obligation.workflow_id
                    and rownum = 1;

            exception
                when no_data_found then
                    l_subm_master_type := null;
                    l_debug := l_debug
                               || '. '
                               || 'No report type found in target workflow for report format '
                               || obligation.rep_format
                               || '. ';

            end;   
       
            ---------------------------------------------------------  
            -- DOWNGRADE LOGIC -- Downgrade if a previously triggered serious rule no longer applies  
            ---------------------------------------------------------  
            if nvl(obligation.rule_fatal, 0) = 1
            or nvl(obligation.rule_public_health_threat, 0) = 1 then
                l_currruleisserious := 1;
                l_downgrade_in_scope := 1;
            else
                l_currruleisserious := 0;
            end if;  
              
            -----------------------------------------------------------           
            -- No existing submission record / existing record is completed - check if rule is applicable   
            -----------------------------------------------------------   
            -- Check if it is in scope to return the case to the original sender or authority (authority is identified based on the country of the event)  
            if
                obligation.rule_no_return_to_reg = 0 -- Exclude
                and obligation.submittertype = 2 /* Manufacturer */
            then -- No, exclude if original sender matches the receiver of the rule / or an authority in the event country  

                gom_write_log(l_debug || 'INFO: GOM_SCHEDULE_DEVICE_SUBMISSION_RECORDS: Mismatch: Do not return case to the Manufacturer (submitter is manufacturer'
                );
                continue;
            end if;    
              
            -- foreign EU region check   
            if nvl(obligation.foreign_eu_only, 0) = 1
            or nvl(obligation.foreign_noneu_only, 0) = 1 then
                if
                    nvl(obligation.foreign_eu_only, 0) = 1
                    and nvl(obligation.incident_region_id, 0) <> 1
                then
                    gom_write_log(l_debug || 'INFO: GOM_SCHEDULE_DEVICE_SUBMISSION_RECORDS: Mismatch: EU foreign cases only is not matching the license'
                    );
                    continue;
                end if;

                if
                    nvl(obligation.foreign_noneu_only, 0) = 1
                    and nvl(obligation.incident_region_id, 0) = 1
                then
                    gom_write_log(l_debug || 'INFO: GOM_SCHEDULE_DEVICE_SUBMISSION_RECORDS: Mismatch: Foreign non-EU licenses rule not matched'
                    );
                    continue;
                end if;

            end if;   
              
            ---------------------------------------------------------------------------------------------- 
            -- At this point we are good to creat a submission if rules match - check matching logic >>  
            ---------------------------------------------------------------------------------------------- 
            l_supercriteria := 0; -- Reset super criteria  
            -----------------------------------------------------------             
            -- Super rules - which can bypass other criteria   
            -----------------------------------------------------------             
             
            -- Tags 
            if obligation.filterontag is not null then
                select
                    count(1)
                into l_tagmatchcount
                from
                    gom_process_master_x_keywords
                where
                        master_id = obligation.incident_id
                    and keyword = obligation.filterontag; -- Not revisioned - no join on revision 
                if l_tagmatchcount = 0 then
                    gom_write_log(l_debug || 'INFO: GOM_SCHEDULE_DEVICE_SUBMISSION_RECORDS: Case des not include the requried tag ');
                    continue; -- Exclude due to missing tags 
                end if;
            end if; 
  
            -----------------------------------------------------------             
            -- End super rules  
            -----------------------------------------------------------           

            if l_supercriteria = 0 then -- Check other criteria - if 0 then check more criteria - else jump to scheduling  
                -----------------------------------------------------------             
                -- Seriousness   
                -----------------------------------------------------------             
                l_temp := 0;
                if
                    nvl(obligation.rule_fatal, 0) = 1
                    and ( obligation.device_event_classification = l_deatheventlabel )
                then
                    l_temp := l_temp + 1;
                end if; -- Match on fatal   
  
                -- Public health threat (device)  
                if
                    nvl(obligation.rule_public_health_threat, 0) = 1
                    and obligation.device_event_classification = l_publichealthlabel
                then
                    l_temp := l_temp + 1;
                end if; -- Match on Seriousness (Public health)   
                   
                -- Serious (Device)  
                if
                    ( nvl(obligation.rule_serious, 0) = 1 )
                    and obligation.device_event_classification = l_deteriorationlabel
                then
                    l_temp := l_temp + 1;
                end if; -- Match on Serious deterioriation in state of health   
              
                -- Other / non-serious 
                if
                    ( nvl(obligation.rule_nonserious, 0) = 1 )
                    and ( obligation.device_event_classification = l_otherlabel
                    or obligation.device_event_classification is null )
                then
                    l_temp := l_temp + 1;
                end if; -- Match on other

                if l_temp = 0 then
                    gom_write_log(l_debug || 'INFO: GOM_SCHEDULE_DEVICE_SUBMISSION_RECORDS: Mismatch: Seriousness criteria not fulfilled'
                    );
                    continue;
                end if;
            end if; -- End l_superCriteria = 0 if-then block (super criteria will go directly to this part of the code and start report scheduling)  
            
          -----------------------------------------------------------   
          -- End detailed logic / matching - if we reach this step, the rule applies (nothing in the rule excluded the Incident) and submission creation is started   
          -----------------------------------------------------------   
            if obligation.showpiidata = 1 then
                l_privacy := 0;
            else
                l_privacy := 1;
            end if;  
        
         -----------------------------------------------------------------------------  
         -- All rules passed -> Schedule!!  
         -----------------------------------------------------------------------------  
            gom_write_log('INFO: GOM_SCHEDULE_DEVICE_SUBMISSION_RECORDS - Scheduling check complete - checking existing submissions for '
                          || obligation.rule_id
                          || '. Incident: '
                          || l_master_id
                          || ' ('
                          || l_revision || ')');

            l_prevscheduledrule := obligation.rule_id; -- Flag - we use this to stop evaluating the same rule again (i.e. to stop assessment of further Events / Products)  
           
         -- Get version label to use for submission record title  
            if l_existing_subm_version = 0 then
                l_versionlabel := 'FU1';
                l_existing_subm_version := 1;
            elsif l_existing_subm_version > 0 then
                l_existing_subm_version := l_existing_subm_version + 1;
                l_versionlabel := 'FU' || to_char(l_existing_subm_version);
            else
                l_versionlabel := 'INITIAL';
                l_existing_subm_version := 0;
            end if;

            if obligation.device_event_classification = 'Death' then
                l_fatal := 1;
            end if;
            if obligation.device_event_classification = l_deteriorationlabel
            or obligation.device_event_classification = l_publichealthlabel then
                l_serious := 1;
            end if;

            select
                count(1)
            into l_subm_record_locked
            from
                gom_wf_tasks
            where
                    wf_task_id = gom_wf_current_task_id(l_existing_subm_master_id)
                and wf_task_lock_proc_rec = 1;  
           
         ------------------------------------------------------------------------  
         -- Existing submission record exists and it is not yet locked / submitted --> Re-generate  
         ------------------------------------------------------------------------  
            if
                l_existing_subm_master_id is not null
                and l_submissiondate is null
                and l_subm_record_locked != 1
                and nvl(l_existing_subm_master_approved, 0) = 0
            then
                l_debug := l_debug
                           || '. '
                           || 'Existing submission record ('
                           || l_existing_subm_master_id
                           || ') is still in workflow - and not locked > Send back to re-generation';
                update gom_process_child
                set
                    child_num_20 = obligation.rule_id,
                    child_num_6 = l_privacy,
                    child_num_10 = null, -- Clear downgrade check flag  
                    child_num_21 = null, -- Clear downgrade flag if set  
                    child_date_1 = null, -- Clear submission date  
                    child_date_2 = null, -- Clear authority confirmation date  
                    child_char255_5 = null, -- Clear transmission details  
                    child_char255_6 = null,
                    child_char4000_1 = null,
                    child_num_12 = l_serious,
                    child_num_13 = l_fatal,
                    child_num_15 = obligation.incident_territory_id,
                    child_num_18 = nvl(l_existing_subm_initial_id, l_submission_id),
                    child_num_23 = obligation.product_master_id,
                    child_date_3 = obligation.device_receipt_date
                where
                        child_id = l_existing_subm_master_id
                    and child_current_revision = 1
                    and page_id = 116; -- Submissions  
                gom_complete_wf_step_new_task(  
                        -- Route back to first workflow step      

                    p_wf_task_instance_id => gom_wf_current_task_inst_id(l_existing_subm_master_id),
                    p_wf_next_task_id     => gom_get_first_wf_task_id(l_wf_id), -- Send back to first task   

                    p_completed_time      => current_timestamp,
                    p_new_revision        => 0 -- Do not create a new revision  
                );

                gom_process_master_aud_proc(l_existing_subm_master_id);  
                   
         ------------------------------------------------------------------------  
         -- Existing submission do not exist and rule Initial switch is enabled - OR existing submission exists and FU switch on rule is enabled   
         ------------------------------------------------------------------------  
            elsif (
                l_versionlabel = 'INITIAL'
                and obligation.rule_initial = 1
            )
            or (
                l_versionlabel != 'INITIAL'
                and obligation.rule_fu = 1
            ) then
                gom_write_log('INFO: GOM_SCHEDULE_DEVICE_SUBMISSION_RECORDS: Create new submission for ' || obligation.rule_id);
                if
                    l_currruleisserious = 0
                    and l_prevruleschedulingwasserious = 1
                then  
                  -- Use timeline from previous submission    
                    begin
                        select
                            obligation.device_receipt_date + child_num_1
                        into l_submission_duedate
                        from
                            gom_process_child
                        where
                                child_id = l_existingruleid
                            and child_current_revision = 1;

                    exception
                        when others then
                            gom_write_log('ERROR: GOM_SCHEDULE_DEVICE_SUBMISSION_RECORDS - Unable to get timeline for downgrade report. Rule: '
                                          || l_existingruleid
                                          || '. Existing Submission: '
                                          || l_downgrade_submission_id
                                          || '. Details: ' || sqlerrm);

                            l_submission_duedate := obligation.duedate;
                    end;

                else
                    l_submission_duedate := obligation.duedate;
                end if;

                gom_newsubmission(
                    p_territory             => null,
                    p_duedate               => l_submission_duedate,
                    p_created               => current_timestamp,
                    p_lastchanged           => current_timestamp,
                    p_regreportid           => null,
                    p_sdbicsrid             => null,
                    p_sdbrulename           => substr(l_versionlabel
                                            || ' Auto-scheduled. HALO Incident requirement: '
                                            || obligation.rule_title, 1, 254),
                    p_submissionreqrecordid => null,
                    p_orgentity_dest        => l_ruledestinationid,
                    p_submission_id         => l_submission_id, -- Returns the submission record ID   
                    p_submission_type       => null,
                    p_master_wf_id          => obligation.workflow_id,
                    p_master_coreprocess    => 3, -- Submissions   
                    p_report_form           => l_subm_master_type,
                    p_parent_id             => l_master_id,
                    p_master_user_id        => null,
                    p_master_orgentity_id   => obligation.master_orgentity_id,
                    p_master_title          => substr(l_versionlabel
                                             || ' Auto-scheduled. Requirement: '
                                             || obligation.rule_title, 1, 254),
                    p_master_notes          => obligation.notes,
                    p_privacy               => l_privacy,
                    p_rule_id               => obligation.rule_id,
                    p_rule_downgrade        => null -- Initial submission - should never be a downgrade  
                );

                l_debug := l_debug
                           || '. '
                           || 'New submission created: '
                           || l_submission_id
                           || '. ';   
                -----------------------------------------------------------             
                -- Transfer country from the rule to the Submission record   
                -----------------------------------------------------------             
                insert into gom_process_master_x_territory (
                    gxt_master_id,
                    gxt_territory_id,
                    gxt_revision/*,	REVISION_ONLY*/
                )
                    select
                        l_submission_id,
                        gxt_territory_id,
                        1/*,	REVISION_ONLY   */
                    from
                        gom_process_master_x_territory
                    where
                            gxt_master_id = obligation.rule_id
                        and gxt_revision = gom_current_prec_revision(obligation.rule_id);   
                
                -- Add submission form details 
                update gom_process_child
                set
                    child_num_10 = null, -- Clear downgrade check flag  
                    child_num_12 = l_serious,
                    child_num_13 = l_fatal,
                    child_num_17 = l_existing_subm_version,
                    child_num_15 = obligation.incident_territory_id,
                    child_num_18 = nvl(l_existing_subm_initial_id, l_submission_id),
                    child_num_23 = obligation.product_master_id,
                    child_date_3 = obligation.device_receipt_date
                where
                        child_id = l_submission_id
                    and child_current_revision = 1
                    and page_id = 116;   
 
                 -----------------------------------------------------------             
                -- Start workflow   
                -----------------------------------------------------------             
                gom_wf_new_task_instance(
                    task_id                => gom_get_first_wf_task_id(obligation.workflow_id),
                    workflow_id            => obligation.workflow_id,
                    processrecord_id       => l_submission_id,
                    processrecord_revision => 1
                );

                l_debug := l_debug
                           || '. '
                           || 'Workflow started for submission '
                           || l_submission_id
                           || '. ';
                gom_process_master_aud_proc(l_submission_id);  
         -------------------------------------------------------------------------------------  
         --   
         -------------------------------------------------------------------------------------  
            else
                l_debug := l_debug
                           || '. '
                           || 'Initial and/or FU submission not in scope for this rule. Submission record: '
                           || l_existing_subm_master_id
                           || '('
                           || l_existing_subm_revision
                           || ')'
                           || '. ';
            end if;

        exception
            when others then
                gom_write_log('ERROR: GOM_SCHEDULE_SUBMISSION_RECORD: Scheduling failed unexpectedly: ' || l_debug);
                raise;
        end;

        gom_write_log('INFO: GOM_SCHEDULE_DEVICE_SUBMISSION_RECORDS: Scheduling process completed. ' || l_debug);
    end loop;  
   ---------------------------------------------------  
   -- Downgrade applicable records  
   ---------------------------------------------------  
    if l_downgrade_in_scope = 1 then  
      
    -- Downgrade submissions that did not re-schedule (Downgrade flag not cleared) - only downgrade if submission date is populated  
        open l_downgrade_cursor for 'select sub.child_id, gm.master_approved_revision, gm.master_wf_id, sub.child_num_17, sub.child_num_20 from gom_process_child sub  
        join gom_process_master gm on gm.master_id = sub.child_id and gm.revision = sub.child_revision  
        where nvl(sub.child_num_10, 0) = 1 -- Downgrade flag set initially - before loop - has not been cleared by any rules  
        and nvl(sub.child_num_21, 0) = 0 -- Not already downgraded submissions  
        and sub.child_num_20 is not null -- Only auto-scheduled records  
        and sub.page_id = 116 -- Submissions  
        and gm.MASTER_COREPROCESS = 3  
        and sub.child_current_revision = 1   
        and (sub.child_id) in   
            (select max(allsubm.master_id) from gom_process_master allsubm   
                join gom_process_child allsubm_child  
                on allsubm_child.child_revision = allsubm.revision and allsubm_child.child_id = allsubm.master_id and allsubm_child.child_num_18 = sub.child_num_18   
            where nvl(allsubm.master_deactivated, 0) = 0   
            and allsubm.current_revision = 1   
            and allsubm.MASTER_PARENT_ID = '
                                    || l_master_id
                                    || ')';

        loop
            fetch l_downgrade_cursor into
                l_downgrade_submission_id,
                l_downgrade_submission_approved,
                l_wf_id,
                l_existing_subm_version,
                l_existingruleid;
            exit when l_downgrade_cursor%notfound;
            select
                count(1)
            into l_subm_record_locked
            from
                gom_wf_tasks
            where
                    wf_task_id = gom_wf_current_task_id(l_downgrade_submission_id)
                and wf_task_lock_proc_rec = 1;  
      
        -------------------  
        -- Downgrade - existing submission is not yet locked, so route back and re-generate as downgrade. keep timeline as-is  
        -------------------  
            if
                (
                    nvl(l_downgrade_submission_approved, 0) = 0
                    and nvl(l_subm_record_locked, 0) = 0
                )
                and l_existing_subm_version > 0
            then
                l_downgrade_record := l_downgrade_submission_id;  
                        -- Restart workflow on existing record  
                gom_complete_wf_step_new_task(  
                        -- Route back to first workflow step      
                    p_wf_task_instance_id => gom_wf_current_task_inst_id(l_downgrade_submission_id),
                    p_wf_next_task_id     => gom_get_first_wf_task_id(l_wf_id), -- Send back to first task   
                    p_completed_time      => current_timestamp,
                    p_new_revision        => 0 -- Do not create a new revision  
                );  
                          
                          
        -------------------  
        -- Nullify - nothing is sent yet, so we nullify the submission record  
        -------------------  
            elsif
                (
                    nvl(l_downgrade_submission_approved, 0) = 0
                    and nvl(l_subm_record_locked, 0) = 0
                )
                and l_existing_subm_version = 0
            then
                l_downgrade_record := l_downgrade_submission_id;  
             
              -- Update task notes with reason and mark record as deactivated  
                update gom_process_master
                set
                    master_deactivated = 1
                where
                        master_id = l_downgrade_submission_id
                    and current_revision = 1;  
              -- Close workflow automatically  
                gom_wf_instance_allcomplete(
                    gom_wf_current_task_inst_id(l_downgrade_submission_id),
                    current_date,
                    current_date
                );
                gom_process_master_aud_proc(l_downgrade_submission_id);  
          
        -------------------  
        -- Downgrade - Create new submission record for downgrade (existing is complete or locked)  
        -------------------  
            else     
           -- Create new record for downgrade  

                l_downgrade_record := gom_clone_process_record(p_process_record_id => l_downgrade_submission_id);
            end if;  
       -- Get downgrade timeline (latest receipt date + timeline on existing rule)  
            begin
                select
                    l_device_receipt_date + child_num_1
                into l_downgrade_duedate
                from
                    gom_process_child
                where
                        child_id = l_existingruleid
                    and child_current_revision = 1;

            exception
                when others then
                    gom_write_log('ERROR: GOM_SCHEDULE_DEVICE_SUBMISSION_RECORDS - Unable to get timeline for downgrade report. Rule: '
                                  || l_existingruleid
                                  || '. Existing Submission: '
                                  || l_downgrade_submission_id
                                  || '. Details: ' || sqlerrm);

                    l_downgrade_duedate := current_date + gom_get_common_profile_value(
                        parameter => 'Auto scheduling',
                        key       => 'Downgrade timeline',
                        flip      => 0
                    );

            end;  
       -- Update submission record details  
            update gom_process_master
            set
                master_title = substr('DOWNGRADE: ' || master_title, 1, 255),  
          
        -- Timeline - set to timeline of downgraded rule + date of latest receipt date  
                master_duedate = l_downgrade_duedate
            where
                    master_id = l_downgrade_record
                and current_revision = 1;

            update gom_process_child
            set
                child_num_21 = 1, -- Downgrade  
                child_date_1 = null, -- Clear submission date  
                child_date_2 = null, -- Clear authority confirmation date  
                child_char255_5 = null, -- Clear transmission details  
                child_char255_6 = null,
                child_char4000_1 = null,
                child_num_2 = null, -- Late  
                child_num_5 = null, -- Late reason  
                child_char255_2 = null -- Other late reason  
            where
                    child_id = l_downgrade_record
                and child_current_revision = 1;

            gom_process_master_aud_proc(l_downgrade_record);
        end loop;

    end if;        
    -- Flag manually submitted records not yet completed - these might need to be updated  
    open l_downgrade_cursor for 'select child_id from gom_process_child sub   
        where nvl(sub.child_num_10, 0) = 1  
        and child_date_1 is null  
        and nvl(sub.child_num_21, 0) = 0 -- Not downgraded submissions  
        and nvl(child_num_20, 0) = 0  -- Only manually scheduled records  
        and sub.page_id = 116 -- Submissions  
        and sub.child_current_revision = 1   
        and (sub.child_id, child_revision)   
        in   
            (select master_id, revision   
            from gom_process_master   
            where nvl(master_deactivated, 0) = 0 and current_revision = 1 and MASTER_PARENT_ID = '
                                || l_master_id
                                || ')';

    loop
        fetch l_downgrade_cursor into l_downgrade_submission_id;
        exit when l_downgrade_cursor%notfound;  
          
      -- Update submission record details  
        update gom_process_master
        set
            master_title = substr('OBS - ' || master_title, 1, 255),
            master_notes = 'The Incident has been updated - the report might need re-generation'
        where
                master_id = l_downgrade_submission_id
            and current_revision = 1;

        gom_process_master_aud_proc(l_downgrade_submission_id);
    end loop;

    if l_debug is null then -- No rules in scope - nothing to process   
        gom_write_log('INFO: GOM_SCHEDULE_DEVICE_SUBMISSION_RECORDS - Scheduling details: '
                      || 'Incident: '
                      || l_master_id
                      || ' ('
                      || l_revision || '). No applicable rules found.');

        gom_update_task_notes(
            p_instance_id  => p_instance_id,
            p_flag         => 0,
            p_notes        => 'Auto-scheduling automation executed: No applicable rules found',
            p_pending_jobs => 0
        );

    else   
            -- Mark end of processing for this particular Incident / record   
        gom_write_log('INFO: GOM_SCHEDULE_DEVICE_SUBMISSION_RECORDS - Scheduling complete: '
                      || 'Incident: '
                      || l_master_id
                      || ' ('
                      || l_revision || ')');

        gom_update_task_notes(
            p_instance_id  => p_instance_id,
            p_flag         => 0,
            p_notes        => 'Auto-scheduling automation executed: For full details on the assessment of rules, see the General application log'
            ,
            p_pending_jobs => 0
        );

    end if;   
      
    -----------------------------------------------------------             
    -- Complete Automation WF step and move to next   
    -----------------------------------------------------------             
    gom_complete_wf_step_bot(p_instance_id);
exception
    when others then
        gom_write_log('ERROR: GOM_SCHEDULE_DEVICE_SUBMISSION_RECORDS - Incident: '
                      || l_master_id
                      || ' '
                      || sqlerrm
                      || '. After: ' || l_debug);

        gom_update_task_notes(
            p_instance_id  => p_instance_id,
            p_flag         => 1,
            p_notes        => 'Auto-scheduling failed unexpectedly. Please see the application log for details',
            p_pending_jobs => 0
        );

end;
/

