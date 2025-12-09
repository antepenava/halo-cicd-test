-- liquibase formatted sql
-- changeset HALO:1764324956197 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_schedule_submission_records.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_schedule_submission_records.sql:null:f24200e1733cc250810c761242cb142b0e4d30f9:create

create or replace procedure halo.gom_schedule_submission_records (
    p_instance_id number
) is 
------------------------------------------------  
-- Purpose:            This automation procedure runs on ICSR records (where configured) and creates submission records based on the applicable ICSR requirement records (rules)  
-- Input/Output:       p_instance_id: The ID of the workflow task instance triggering the update  
-- Changes:            1.0, 2020-07-31 Created (PSP)  
--                     2.0, 2020-11-02 Updated due to HALO 2.3.1 (PSP)  
--                     3.0, 2020-11-16 PSP - Updated to re-generate if existing submission exists and is not yet locked  
--                     3.0, 2020-11-18 PSP - Updated to avoid removal of downgrade flag when initial and FU triggers are split on two rules.  
--                     4.0, 2020-12-08 PSP - Updated to retrieve combination device codes from all products - not just the scheduling product (2.3.2)   
--                                           Updated to respect no return to regulator 
--                                           Updated to skip unknown/unrelated causality when scheduling study cases 
--                     5.0, 2021-04-12 PSP - Updated to consider BLINDED IMP products when no blinding information is available (assumed blinded) 
--                     6.0, 2021-05-04 PSP - Placeholder for merging with HALO 3.x changes 
--                     7.0, 2021-08-29 PSP - HAL-24: Updated to keep original subm. date for Downgrade reports + including drug not admin. criteria
--                     8.0, 2022-01-11 PSP - Revised due to HALO 4.0 - changing scheduler to v2. 
--                                           Updated logic determining if case should be returned to original sender / authority (based on entity type "Authority")  
--                                           Updated determination of receiver (take configured product owner, if rule has no destination configured) 
--                                           Updated product logic to use the new product structure (MPD_MP and underlying license structure) 
--                                           Updated SMQ logic to use MedDRA collection from the Labelling module (requires migration of MEDDRA_SMQ_CONFIG to the labelling module) 
--                                           Updated seriousness criteria to consider the Device event classification (for device related criteria) 
--                                           Updated due date calculation to include defice MFR awareness date for Device cases 
--                                           Updated to filter on medically confirmed flag
--                                           Updated to accept MPs without an owner 
--                                           Minor update of License type mapping (updated to use ID instead of name)
--                     8.1, 2022-05-15 PSP:  JIRA HLP-964
--                                           Updated to sort products and process accordingly (added sort_order)
--                                           Added product record ID and license ID (added to submission record)
--                                           Added ability to schedule on specific tags (keywords) only
--                                           Updated license x table to be left joined (to support rules where licenses are not required) 
--                                           Updated study filter to support multiple study selections (changed = 1 to > 0 in study criteria rule)
--                                           Updated product blinding check to use D.G_K_2_5 != 'true' instead of the MPID of the dummy blinded product
--                                           Source of the Submission details form, auth. number updated to child_char255_15 
--                                           Resolved bug in blinding flag check (added nvl) 
--                                           Changed timeline to pick regulatory timeline instead of internal timeline (CHILD_NUM_1) 
--                                           Added value 7 to the causality assessment check (ignore all causality) 
--                      8.2, 2022-06-09 PSP: HLP-1361: Updated to stamp the master_id of the trigger product into the submission record and added population of latest receipt date
--                                           Minor editorial updates to use procedure for workflow instance updates (readability update only)  
--                      8.3, 2022-06-15 PSP: HLP-1340: Bug fix (Scheduling on similar ingredients + MedDRA Collection filters) + SMQ search filters
--                      8.4, 2022-07-01 PSP: HLP-1505: Updated sort order of rule evaluation, to run main products first (and other ingredient products secondly)
--                      8.5, 2022-06-07 PSP: HLP-1609: Added sort order of event  
--                      8.6, 2022-08-24 PSP: HLP-2147: Updated to populate submission details before triggering workflow logic 
--                      8.7, 2022-08-25 PSP: Removed device specific logic (moved to separate scheduler). Combination product logic is preserved.
--                      8.8, 2022-10-13 PSP: HLP-2241: Updated logic to pickup exclusions to support keyword exclusions
--                                           added ExcludeOnTag, updated lack of eff. to use the SMQ instead of hardcoded PT code, Updated return to sender (now, it is a tickmark instead of a select list)
--                                           Return to sender filter updated to ensure it runs on all sender types (removed "and obligation.icsr_original_sender = 1"),
--                                           non-valid logic changed to use configurable keyword instead of tickmark
--                      8.9, 2022-12-09 PSP  HLP-3103: Added to_char on child_char255_18 (minor bug fix)
--                      9.0, 2022-11-04 PSP: HLP-2630: Updated literature criteria
--                      9.1, 2023-02-02 PSP: HLP-3336: Added population of the icsr revision field on the submission details record
--                      9.2, 2023-02-26 DAL: Replaced FULL_NAME with MASTER_TITLE of Product. 
--                      9.3, 2023-03-09 PSP: HLP-3984: Updated to allow records to schedule without causality entered in the ICSR 
--                                              (now evaluating all prod/event combinations also if no causality exists) + minor performance optim (remove use of is null) 
--                                              + added reporter country as default if event country is blank
--                      9.4, 2023-04-16 PSP: HLP-4404: Added page_id = 27 filter on gom_process_child
--						9.5, 2023-05-10 VK:	 HLP-4733: Removed GroupSeq filter, added scheduledOnCaseProduct to the order by clause to first process rules where product matches license
--						9.6, 2023-05-12 VK:  HLP-3608: Added logic for rules that match on product license to link on AUTH_STATUS_ID field of MPD_MP_LICENSE
--                      9.7, 2023-05-25 VK:  HLP-5062: Product license records no longer need to have Master_type
--                      9.8, 2023-06-02 PSP: HLP-5045: Various performance improvements and re-factoring. 
                        --                   Please note that scheduling on same ingredient is still turned off. Instead the MAH is now found via the license MAH (if no available, then PRODUCT MAH is used. Default is still Destination in the rule.)
--                      9.9, 2023-06-11 PSP: HLP-5310: Added option to schedule on interacting drugs in addition to suspect / drug. not adm.
--                                                      Added support of multiple include / exclude tags
--                      10.0, 2023-06-24 PSP: HLP-5263 Added support for masking of reporter when not physician (PII logic)    
--                      11.0, 2023-06-26 PSP: HLP-5534 Updated to handle timestamps in c.1.5 (truncated to use the first 8 chars)
--                      11.1, 2023-07-07 VK:  HLP-5062: Added a check to not include nullified PI-MP links and updated license authorisation status refID
--                      11.2, 2023-07-31 VK:  HLP-5887: Disabled matching of sender of the report on event country
--                      11.3, 2023-08-02 VK:  HLP-5828: When selecting reporting destination logic is: rule destination > product mah org entity group > product mah org entity
--                      11.4, 2023-08-09 VK:  HLP-5949: Scheduler now passes on the PRESERVE_CASE_LICENSE checkbox value from rule to submission record
--                      11.5, 2023-08-14 VK:  HLP-6058: Small bugfix - scheduleTargetDestination_ID and GPM_L filtered for current_revision
--                      11.6, 2023-08-25 PSP: HLP-6224 Updated privacy logic to support new code list values (besides Yes/No). Note: Submission Details page 116 still has reversed logic on Yes/no!  
--                      11.7, 2023-09-09 VK:  HLP-6236: Added logic to support scheduling on product licenses for rules with multiple countries where ICSR country and license country don't match
--                      11.8, 2023-06-02 PSP: HLP-2890: Same ingredient logic turned back on. Customers should not use this option without proper performance testing and review of the product structure (i.e. MAHs with a vast product library and high-level coding should NOT use this option for auto-scheduling as the resulting number of submissions grows exponentially)
--                      11.9, 2023-09-26 VK:  HLP-5887: Updated logic check for when cases shouldn't return to the orginal sender
--                      11.10, 2023-11-12 PSP: HLP-7079: Downgrades should not trigger when submission is not applicable due to keyword exclusions (customers use this to suppress submission - which should not cause downgrades)    
--                      11.11, 2023-12-04 psp: HLP-7319: Updated this section to left join (when matching on the "old" master type, the license status does not have to be popualted): LEFT JOIN GOM_LV AUTH on auth.lv_numval1 = lic.AUTH_STATUS_ID and auth.lv_refid = 100580
--                      11.12, 2023-12-19 PSP: HLP-7499: Added switch Auto scheduling > Disable downgrade logic
--                      11.13, 2024-01-11 PSP: HLP-7610: Bug fix for "and nvl(rule_details.child_char255_9, '0') != '0'" (fixed invalid number error)
--                      11.14. 2024-02-28 GK: CUST-212: Removing 'Copy of' part of the downgrade titles in this instance
--                      11.15. 2024-03-05 VK: HLP-8327: If ignore license option is selected the study criteria will be evaluated
--                      11.16. 2024-03-05 VK: HLP-6476: If ignore license option is selected a case must be coded to a product
--                      11.17, 2024-02-03 PSP: HLP-8309: Added sort by child_num_1 ASC in the first loop to ensure that rules with shortest timelines are evaluated first.
--						      11.18, 2024-03-14 VK: HLP-8386: Various bugfixes, see full ticket
--                      12.0, 2024-03-28 GK: HLP-7241: Writting submission records log in the GOM_SCHEDULE_SUBMISSION_RECORDS_LOG instead of the application log while inside the rule_details and obligations code loops
--                      12.1, 2024-04-19 VK:  HLP-8715: Added filtering based on c_1_3
--                      12.2  2024-05-03 VK: CUST-541: Stopped async execution of schedulers if the submissions are manually triggered on the frontend
--                      12.3, 2024-06-17 VK:  HLP-9439: Fixed event_territory_id pulling in the region instead of territory id
--                      12.4, 2023-11-10 VK:  HLP-6193: Changed logic so that if case is coded to a substance that all substance variants that share a substance group with it also trigger submission added handeling for SPs and NPCGs as well
--                      12.5,2024-05-06 VK:  HLP-8954: Changed case country calculation to preffer reporter country
--                      12.6, 2024-11-21 PSP: HLP-11089: Made switch lookup robust to missing switch values: nvl(GOM_GET_COMMON_PROFILE_VALUE('Auto scheduling', 'Disable downgrade logic'), '0') = '0'    
--                      12.7  2025-10-17 VK:  HLP-15482: Updated the causality source and resuls joins to be case insensitive
--                      12.8  2025-11-27 Akash HLP-15423 Updated the causality block for unknown/unknown causality when scheduling

------------------------------------------------   

    l_devicetypeidentifier          varchar2(100) := 'Device';
    l_master_id                     number := gom_get_instance_master_id(p_instance_id);
    l_submission_id                 number;
    l_debug                         varchar2(4000);
    l_currruleisserious             number;
    l_prevruleschedulingwasserious  number;
    l_downgrade_cursor              sys_refcursor;
    l_downgrade_submission_id       number;
    l_downgrade_submission_approved number;
    l_downgrade_in_scope            number;
    l_downgrade_flag                number;
    l_downgrade_record              number;
    l_icsr_receipt_date             date;
    l_downgrade_duedate             date;
    l_submission_duedate            date;
    l_subm_record_locked            number;
    l_revision                      number := gom_current_prec_revision(l_master_id);
    l_wf_id                         number;
    l_existing_subm_master_id       number;
    l_existing_subm_revision        number;
    l_existing_subm_master_approved number;
    l_existing_subm_version         number;
    l_existing_subm_initial_id      number;
    l_existingruleid                number;
    l_prevscheduledrule             number;
    l_prev_scheduledformat          varchar2(100);
    l_versionlabel                  varchar2(100);
    l_subm_master_type              number; -- Report type (ID in submission record)  
    l_temp                          number;
    l_blind                         number;
    l_privacy                       number;
    l_reported_causal               number;
    l_reported_noncausal            number;
    l_determined_causal             number;
    l_determined_noncausal          number;
    l_listedness                    number;
    l_causal                        number;
    l_serious                       number;
    l_fatal                         number;
    l_lt                            number;
    l_device_combination_code       varchar2(100);
    l_submissiondate                date;
    l_supercriteria                 number;
    l_ruledestinationid             number;
    l_tagmatchcount                 number;
    l_lit_count                     number;
    l_primaryrepcountry             varchar2(2 char);
    l_scheduleoninteracting         varchar2(10 char) := nvl(
        gom_get_common_profile_value(
            parameter => 'Auto scheduling',
            key       => 'Schedule on interacting drugs',
            flip      => 0
        ),
        'No'
    );
begin
    l_downgrade_in_scope := 0; -- Will be updated to 1 if the ICSR is in scope for downgrade - if 1 and if a submission record is linked to an auto-rule that no longer fires, then the record is downgraded 
    -- Set the downgrade check flag on all submissions (to be able to downgrade records - if the flag is not reset, the record no longer auto-schedules and is a potential downgrade candidate (depending on seriousness, schedule type etc.)) 
    -- This flag is used to skip processing of more rules for the same submission 
    -- Latest, locked/completed/submitted record only 

    select
        count(1)
    into l_lit_count
    from
        gom_attachment
    where
            master_id = l_master_id
        and revision = l_revision
        and comments = '1';

    begin
        select
            c_2_r_3
        into l_primaryrepcountry
        from
            gom_e2br3_c_2_r
        where
                master_id = l_master_id
            and revision = l_revision
            and c_2_r_5 = 1; /* Primary only */
    exception
        when others then
            l_primaryrepcountry := null;
    end;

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
                and master_parent_id = l_master_id -- All submissions on current ICSR 
                and current_revision = 1
            group by
                child_num_18 /* Group on submissions with same initial submission ID (to find latest submission) */
        ); 

     -- Get combination problem codes from all products 
    begin
        select
            devcode.b_4_k_20_fda_19_1b
        into l_device_combination_code
        from
            gom_e2bfda_b_4_k_20_fda_19_r devcode
        where
                devcode.b_4_k_20_fda_19_1a = '01'
            and devcode.master_id = l_master_id
            and revision = l_revision
            and rownum = 1; -- There should only be one device problem code per product                        -- Product details 
    exception
        when no_data_found then
            l_device_combination_code := '';
    end;

    gom_update_task_notes(
        p_instance_id  => p_instance_id,
        p_flag         => 1,
        p_notes        => 'Scheduling of submissions started',
        p_pending_jobs => 0
    ); --CUST-541
    commit;
    -------------------------------------------------------------------------- 
    -- Loop through the rules found (Attributes in overall criteria / matching logic: Rep_Format, Duedate, Workflow_ID, scheduleTargetDestination_ID, Rule_ID, Rule_Title, GroupSeq)  
    -------------------------------------------------------------------------- 
    for rule_details in (	
        /*+ materialize */
        select
            rule_type.lv_charval1         rule_master_type,
            rule.master_orgentity_dest_id,
            rule.master_type              rule_master_type_id,
            rule.master_id                rule_id,
            rule.master_title             rule_title,
            rule.master_orgentity_id,
            rule.master_study_id,
            rule_details.child_num_9      rule_non_valid,
            rule_details.child_char255_28 rule_non_valid_tag,
            rule_details.child_char255_11 rule_lack_of_effect,
            rule_details.child_char255_10 rule_lack_of_effect_smq,
            rule_details.child_char255_12 rule_no_return_to_reg,
            rule_details.child_char255_13 rule_med_confirmed,
            rule_details.child_char255_15 rule_drug_not_adm,
            rule_details.child_char255_16 rule_causality,
            rule_details.child_char255_18,
            rule_details.child_char255_19 rule_smq,
            rule_details.child_char255_20 rule_smq_type,
            rule_details.child_char255_35,
            rule_details.child_char255_40 filterontag,
            rule_details.child_char255_27 excludeontag,
            rule_details.child_char255_7  foreign_eu_only,
            rule_details.child_char255_8  foreign_noneu_only,
            rule_details.child_char255_9,
            rule_details.child_char4000_3,
            rule_details.child_char4000_4,
            rule_details.child_char4000_5,
            rule_details.child_num_1,
            rule_details.child_num_23     rule_listed,
            rule_details.child_num_11     rule_unlisted,
            rule_details.child_num_2      rule_literature,
            rule_details.child_num_24,
            rule_details.child_num_4,
            rule_details.child_num_5      rule_initial,
            rule_details.child_num_6      rule_fu,
            rule_details.child_num_7,
            rule_details.child_num_8,
            rule_details.child_num_10,
            rule_details.child_num_25     rule_fatal,
            rule_details.child_num_26     rule_lifethreatening,
            rule_details.child_num_15     rule_serious,
            rule_details.child_num_13     rule_nonserious,
            rule_details.child_char255_29 rule_preserve_lic,
            rule_report_formats.format    rule_report_formats,
            ruleterr.lv_numval1           rule_territory_id,
            ruleterr.lv_charval2          rule_territory_iso2,
            rule_details.child_char255_39 case_type
        from
            gom_process_master             rule
            left join gom_process_master_x_territory rt
            left join gom_lv                         ruleterr on ruleterr.lv_numval1 = rt.gxt_territory_id
                                         and ruleterr.lv_refid = 1 -- Territories
                                          on rt.gxt_master_id = rule.master_id
                                                                      and rt.gxt_revision = rule.revision
            join gom_lv                         rule_type on rule_type.lv_numval1 = rule.master_type
                                     and rule_type.lv_numval2 = rule.master_wf_id
                                     and rule_type.lv_refid = 10 -- Types
            join gom_process_child rule_details
            join (
                select
                    upper(lv_charval1) format,
                    lv_numval1         type_id
                from
                    gom_lv
                where
                    lv_refid = 700
            )                              rule_report_formats on rule_report_formats.type_id in (
                select
                    regexp_substr(rule_details.child_char255_14, '[^:]+', 1, level)
                from
                    dual
                connect by
                    regexp_substr(rule_details.child_char255_14, '[^:]+', 1, level) is not null
            ) on rule_details.child_id = rule.master_id
                 and rule_details.page_id = 27 /* reg. intel */
                 and rule_details.child_revision = rule.revision  
            -- Deactivated flag is not set on child form  
                 and nvl(rule_details.child_char255_37, 0) = 0   
        -- Record is not nullified  
        where
                nvl(rule.master_deactivated, 0) = 0  
        -- Current rule record  
            and rule.current_revision = 1
            and rule_details.child_num_29 = 1 -- Submission required
            and nvl(rule_details.child_char255_14, '-') != '-'
            and nvl(rule_details.child_char255_9, '0') != '0' -- Only include fully configured rules  
            and instr(rule_type.lv_charval1, l_devicetypeidentifier) = 0 -- Exclude Device rules
        order by
            child_num_1 asc,
            master_orgentity_dest_id,
            rule_report_formats
    ) 

    /* Loop through the incident events / products and other case data */ loop
        halo_db_logger.write_log('ICSR', 'HALO', null, 'GOM_SCHEDULE_SUBMISSION_RECORDS', 1,
                                 'INFO: GOM_SCHEDULE_SUBMISSION_RECORDS - Found rule '
                                 || rule_details.rule_title
                                 || ' ('
                                 || rule_details.rule_id
                                 || ')'
                                 || '. ICSR: '
                                 || l_master_id
                                 || ' ('
                                 || l_revision
                                 || '), now finding obligations.');

        for obligation in (
            select
                duedate,
                scheduletargetdestination_id,
                notes,
                license,
                license_id,
                incident_region_id,
                event_fatal,
                event_lifethreatening,
                event_hospitalization,
                event_disabling,
                event_congenital,
                event_other_serious,
                event,
                product,
                unblind,
                showpiidata,
                event_id,
                product_rec_id,
                event_meddrallt,
                incident_id,
                incident_revision,
                fullfil_exp_criteria,
                event_llt_code,
                c_1_1,
                event_territory_id,
                icsr_nullify_amend,
                icsr_study_type,
                icsr_original_sender,
                susprod_type,
                icsr_receipt_date,
                incident_sender_dest_id,
                med_confirmed,
                license_auth_number,
                product_master_id
            from
                (
                    select    

                /* Submission due date logic */
                        case
                            when rule_details.child_num_4 = 2 then
                                current_date + rule_details.child_num_1 /* "when received from HQ" */
                            when nvl(c.c_1_5, '-') != '-'     then
                                to_date(substr(c.c_1_5, 1, 8),
                                        'YYYYMMDD') + rule_details.child_num_1 /* Submission date OR Latest receipt + Reporting timeline (Days) */-- else to_date(C.C_1_5, 'YYYYMMDD') + rule_details.CHILD_NUM_1 end Duedate, /* Submission date OR Latest receipt + Reporting timeline (Days) */ 
                            else
                                null
                        end                                    duedate, 

                -- Destination logic - use the configured product owner, if no reporting destination is provided in the rule.
                        nvl(rule_details.master_orgentity_dest_id,
                            (
                            select
                                nvl(o.master_parent_id, o.master_id)
                            from
                                gom_process_master o
                            where
                                    master_id = mp.mah_org_id
                                and current_revision = 1
                                and master_deactivated != 1
                        ))                                     scheduletargetdestination_id,
                        rule_details.child_char4000_3          notes, /* Requirement verbatim notes  */
                        case
                            when gpm_l.master_id is not null then
                                gpm_l.master_title
                                || ' ('
                                || gpm_l.master_id
                                || ')'
                        end                                    license,
                        gpm_l.master_id                        license_id,
                        event_territory.lv_numval2             incident_region_id,
                        e.e_i_3_2a                             event_fatal,
                        e.e_i_3_2b                             event_lifethreatening,
                        e.e_i_3_2c                             event_hospitalization,
                        e.e_i_3_2d                             event_disabling,
                        e.e_i_3_2e                             event_congenital,
                        e.e_i_3_2f                             event_other_serious,
                        e.id                                   event_id,
                        d.id                                   product_rec_id, 
                --MP.FULL_NAME product,
                        p.master_title                         product,
                        e.e_i_1_2                              event,
                        rule_details.child_num_24              unblind,
                        rule_details.child_char255_35          showpiidata,
                        e.e_i_2_1b                             event_meddrallt,
                        incident.master_id                     incident_id,
                        incident.revision                      incident_revision,
                        'true'                                 fullfil_exp_criteria,  --Set C.1.7 to always yes for auto-scheduled submissions
                        e.e_i_2_1b                             event_llt_code,
                        c.c_1_1                                c_1_1,
                        event_territory.lv_numval1             event_territory_id,
                        c.c_1_11_1                             icsr_nullify_amend,
                        c.c_5_4                                icsr_study_type,
                        c.c_1_8_2                              icsr_original_sender,
                        d.g_k_1                                susprod_type,
                        to_date(substr(c.c_1_5, 1, 8),
                                'YYYYMMDD')                    icsr_receipt_date,
                        incident.master_orgentity_dest_id      incident_sender_dest_id,
                        e.e_i_8                                med_confirmed,
                        d.sort_order                           product_sort_order,
                        e.sort_order                           event_sort_order,
                        nvl(lic.application_num, lic.auth_num) license_auth_number,
                        mp.master_id                           product_master_id
                    from
                             gom_process_master incident  
                --------------------------------------------------------------------------- 
                -- Join main ICSR details
                --------------------------------------------------------------------------- 
                        join gom_e2br3_c                            c
                        left join gom_process_master                     vt on current_revision = 1
                                                           and nvl(vt.master_deactivated, 0) = 0
                                                           and vt.master_wf_id = 401 -- studies
                                                           and vt.master_title = c.c_5_3 -- Join study to get study ID 
                                                            on c.master_id = incident.master_id
                                                                                            and c.revision = incident.revision  

                -------------------- 
                -- Event / Product relations - ICSR. At this point we are not looking at relatedness - this information will be pulled out later. 
                        left join (
                            select
                                e.id        event_id,
                                g.id        product_id,
                                l_master_id master_id,
                                l_revision  revision
                            from
                                gom_e2br3_e   e,
                                gom_e2br3_g_k g
                            where
                                    e.master_id = l_master_id
                                and e.revision = l_revision
                                and g.master_id = l_master_id
                                and g.revision = l_revision
                                and ( g.g_k_1 in ( 1, 4 )
                                      or ( g.g_k_1 = 3
                                           and l_scheduleoninteracting = 'Yes' ) )

                /* SUSPECT / DRUG NOT ADM. / INTERACTING ONLY */
                        ) medeventcombi  

                -- Join case events
                        join gom_e2br3_e                            e
                        left join gom_lv                                 event_territory on event_territory.lv_charval2 = e.e_i_9
                                                            and lv_refid = 1 on e.master_id = medeventcombi.master_id
                                                                                and e.revision = medeventcombi.revision
                                                                                and e.id = medeventcombi.event_id  

                    -------------------------------
                    -- START PRODUCT BLOCK - This is often the query to use for debugging when scheduling does not run as expected..    
                        join gom_e2br3_g_k d
                        join halo.map_reported_term                 m on d.map_reported_term_id = m.map_reported_term_id
                        --if case is coded to a substance include all the substance variants as well
                        left join mpd_pi                                 syn on syn.mpd_pi_id = m.mpd_pi_id
                                                and syn.name_variation_type_id in ( 6, 8 ) -- decode synonims to parent substance or variant
                        join halo.mpd_pi                            pi on ( ( pi.mpd_pi_id = m.mpd_pi_id
                                                   and pi.name_variation_type_id not in ( 6, 8 ) )
                                                 or ( pi.mpd_sp_id = syn.mpd_sp_id
                                                      and pi.name_variation_type_id in ( 5, 7 ) ) )
                        left join halo.mpd_sp                            sp on pi.mpd_pi_id = sp.mpd_pi_id -- Substances and SPs
                        left join halo.mpd_sp                            spp on sp.mpd_sp_subs_sp_id = spp.mpd_sp_id
                        left join halo.mpd_sp                            sppp on spp.mpd_sp_parent_id = sppp.mpd_sp_id
                        left join mpd_substance_group grp
                        join mpd_substance_group_substance          sgs on grp.mpd_substance_group_id = sgs.mpd_substance_group_id
                        join mpd_substance                          sbs on sgs.mpd_substance_id = sbs.mpd_substance_id
                                                  and sbs.nullified_date is null
                        join mpd_pi                                 pi2 on sbs.halo_code = pi2.halo_code
                                           and pi2.nullified_date is null on ( pi.halo_code = grp.base_substance_halo_code
                                                                               and pi.name_variation_type_id = 5 )
                                                                             or ( sppp.halo_code = grp.base_substance_halo_code
                                                                                  and pi.name_variation_type_id in ( 10, 30, 50, 70 )
                                                                                  )
                                                                             and pi.nullified_date is null
                        left join halo.mpd_sci_ing_grp spgrp --NPCG logic
                        join gom_process_master                     pbg on spgrp.master_id = pbg.master_parent_id
                                                       and pbg.current_revision = 1
                        join mpd_mp_group                           pbg_mp on pbg.master_id = pbg_mp.master_id
                                                    and pbg.revision = pbg_mp.revision on pi.mpd_pi_id = spgrp.mpd_pi_id
                                                                                          and spgrp.revision = gom_current_prec_revision
                                                                                          (spgrp.master_id)
                        left join halo.mpd_pi_link_mp                    l on ( ( m.mpd_pi_id = l.mpd_pi_id
                                                               or ( pi2.mpd_pi_id = l.mpd_pi_id
                                                                    and pi.name_variation_type_id in ( 5, 10, 30, 50, 70 ) )
                                                               or ( pbg_mp.mpd_pi_id = l.mpd_pi_id
                                                                    and pi.name_variation_type_id = 9 ) )
                                                             or ( l.mpd_pi_id = pi.mpd_pi_id
                                                                  and syn.name_variation_type_id in ( 6, 8 ) ) )
                                                           and l.nullified_date is null
                        join halo.mpd_mp                            mp on mp.mpd_mp_id = l.mpd_mp_id -- Direct match on product
                        join gom_process_master                     p on p.current_revision = 1
                                                     and nvl(p.master_deactivated, 0) = 0
                                                     and p.master_id = mp.master_id
                                                     and p.revision = mp.revision
                                                     and p.master_wf_id = 721 -- Company product workflow only
                        left join halo.gom_process_master_linked_records x on mp.master_id = x.master_id
                                                                              and mp.revision = x.revision
                        left join halo.mpd_mp_license                    lic -- LEFT JOIN SINCE NOT ALL RULES REQUIRE A LICENSE TO BE FOUND (I.E. REPORTING TO MANUFACTURERS)
                        left join gom_lv                                 auth on auth.lv_numval1 = lic.auth_status_id
                                                 and auth.lv_refid = 100580
                        join halo.gom_process_master                gpm_l
                        left join gom_lv                                 lic_type on gpm_l.master_type = lic_type.lv_numval1
                                                     and gpm_l.current_revision = 1
                                                     and gpm_l.master_deactivated = 0
                                                     and lic_type.lv_refid = 10
                                                     and lic_type.lv_numval2 = gpm_l.master_wf_id on lic.master_id = gpm_l.master_id on
                                                     x.linked_master_id = lic.master_id
                                                                                                                                     and
                                                                                                                                     lic.revision = gpm_l.revision
                                                                                                                                     and
                                                                                                                                     gpm_l.current_revision = 1
                                                                                                                                     on
                                                                                                                                     d.master_id = l_master_id
                                                                                                                                         and
                                                                                                                                         d.revision = l_revision
                                                                                                                                         and
                                                                                                                                         (
                                                                                                                                         d.g_k_1
                                                                                                                                         in
                                                                                                                                         (
                                                                                                                                         1
                                                                                                                                         ,
                                                                                                                                         4
                                                                                                                                         )
                                                                                                                                             or
                                                                                                                                             (
                                                                                                                                             d.g_k_1 = 3
                                                                                                                                                and
                                                                                                                                                l_scheduleoninteracting = 'Yes'
                                                                                                                                                )
                                                                                                                                                ) -- Suspect + Drug not admin. - or Interacting depending on sys. config.

                    -- END PRODUCT BLOCK    
                    -------------------------------
                                                                                                                                         and
                                                                                                                                         d.id = medeventcombi.product_id

                    -- Event/drug matrix  
                                                                                                                                         
                                                                                                                                         on
                                                                                                                                         (
                                                                                                                                         medeventcombi.master_id = c.master_id
                                                                                                                                             and
                                                                                                                                             medeventcombi.revision = c.revision
                                                                                                                                             ) 

                    ---------------------------------------- 
                    -- End join on ICSR specific tables 
                    ---------------------------------------- 
                ---------------------------------
                -- Overall Reporting rule Criteria - find matching rules  
                ---------------------------------
                    where
                            incident.master_id = l_master_id
                        and incident.revision = l_revision
                        and nvl(incident.master_deactivated, 0) = 0
                        and ( p.master_id is not null
                              or rule_details.child_num_10 = 1 )--there must be a linked product
                        and instr(':'
                                  || nvl(rule_details.case_type, '')
                                  || ':',
                                  ':'
                                  || c.c_1_3
                                  || ':') > 0
                -- Find destination in priorized order:
                -- 1. Hard config. from the rule
                -- 2. MAH of the licens(s) - this allows multiple reports to be scheduled for licenses linked to the same product
                -- 3. MAH of the product - this allows multiple reports to be scheduled for product(s) in the mapped index.
                        and (
                            select
                                1
                            from
                                gom_process_master
                            where
                                    master_id = nvl(rule_details.master_orgentity_dest_id,
                                                    nvl(lic.mah_org_id, mp.mah_org_id))
                                and current_revision = 1
                                and nvl(master_deactivated, 0) = 0
                        ) = 1

                -- Territory
                        and ( 
                        -- DOMESTIC ticked on rule and ICSR country of incidence AND equals Rule country   
                         ( rule_details.child_num_7 = 1
                                and rule_details.rule_territory_iso2 = nvl(l_primaryrepcountry, event_territory.lv_charval2) )
                              or  
                        -- FOREIGN ticked on rule and Rule country does NOT match the ICSR country  
                               ( rule_details.child_num_8 = 1
                                   and rule_details.rule_territory_iso2 != nvl(l_primaryrepcountry, event_territory.lv_charval2) ) )
                        and      
                    ---------------------------------------------------- 
                    -- ICSR PRODUCT AND STUDY FILTERS  -- 
                    ---------------------------------------------------- 
                         ( ( ( ( 
                                    --------------------------------------  
                                    -- LICENSE CRITERIA -- 
                                    --------------------------------------  
                                    -- License available in the rule country list
                         lic.auth_country_code in (
                            select
                                ruleterr.lv_charval2
                            from
                                gom_process_master             rule
                                left join gom_process_master_x_territory rt
                                left join gom_lv                         ruleterr on ruleterr.lv_numval1 = rt.gxt_territory_id
                                                             and ruleterr.lv_refid = 1 -- Territories
                                                              on rt.gxt_master_id = rule.master_id
                                                                                          and rt.gxt_revision = rule.revision
                            where
                                    rule.master_id = rule_details.rule_id
                                and current_revision = 1
                        )
                                    and ( -- License type matches the type of rule on license master_type field
                                     upper(lic_type.lv_charval1) = upper(rule_details.rule_master_type)
                                          or 
                                    --License type match on the Authorization Status field
                                           upper(auth.lv_charval1) = upper(rule_details.rule_master_type) )
                                    and nvl(rule_details.child_num_10, 0) = 0 )
                                  or rule_details.child_num_10 in ( 1, 2 ) )
                                and ( ( vt.master_id in (
                            select
                                regexp_substr(rule_details.child_char4000_5, '[^:]+', 1, level)
                            from
                                dual
                            connect by
                                regexp_substr(rule_details.child_char4000_5, '[^:]+', 1, level) is not null
                        )
                                        or nvl(rule_details.child_char4000_5, '-') = '-'
                                        or nvl(c.c_5_3, '-') = '-' ) ) )
                    --------------------------------------  
                    -- OTHER PRODUCT CRITERIA (Exclude / include specific products) 
                    --------------------------------------  
                              and ( nvl(rule_details.child_char4000_4, '-') = '-'
                                    or -- Ignore specific product criteria 
                                     ( rule_details.child_char255_18 = '1'
                                         and mp.master_id in (
                            select
                                regexp_substr(rule_details.child_char4000_4, '[^:]+', 1, level)
                            from
                                dual
                            connect by
                                regexp_substr(rule_details.child_char4000_4, '[^:]+', 1, level) is not null
                        ) )
                                    or -- Match on product 
                                     ( rule_details.child_char255_18 = '0'
                                         and mp.master_id not in (
                            select
                                regexp_substr(rule_details.child_char4000_4, '[^:]+', 1, level)
                            from
                                dual
                            connect by
                                regexp_substr(rule_details.child_char4000_4, '[^:]+', 1, level) is not null
                        )  -- Exclude product    
                         ) ) )
                )/* End ICSR product / study specific filters */
            where
                scheduletargetdestination_id is not null

            /* Sort by shortest dueDate to schedule against rule with shortest timeline.  scheduledOnCaseProduct included so that rules where product matched directly to the license are processed first.
                Rule ID is included to ensure that an entire rule is processed sequentially  
                - this allows us to jump to next rule, once/if rule is triggered (avoiding evaluation of every single event/product pair) */
            order by
                product_sort_order asc,
                event_sort_order asc
                -- Process products according to sort order to make sure we schedule on the primary (this matters if multiple products fulfil the criteria)
        ) loop
            halo_db_logger.write_log('ICSR', 'HALO', null, 'GOM_SCHEDULE_SUBMISSION_RECORDS', 1,
                                     'INFO: GOM_SCHEDULE_SUBMISSION_RECORDS - Scheduling check initated for rule '
                                     || rule_details.rule_id
                                     || '. ICSR: '
                                     || l_master_id
                                     || ' ('
                                     || l_revision
                                     || ')'); 

        -- If rule is already run and scheduled, then skip to next  
            if
                obligation.scheduletargetdestination_id = l_prevscheduledrule
                and rule_details.rule_report_formats = l_prev_scheduledformat
            then
                continue;
            end if;
            begin
                l_causal := null; -- Default not causal 
                l_serious := null;
                l_fatal := null;
                l_lt := null;
                l_existing_subm_version := null;
                l_existing_subm_initial_id := null;
                l_icsr_receipt_date := obligation.icsr_receipt_date;
                l_debug := 'INFO: ICSR: '
                           || l_master_id
                           || ' ('
                           || l_revision
                           || '). Product: '
                           || obligation.product
                           || '. Event: '
                           || obligation.event
                           || '. License: '
                           || obligation.license
                           || ', Rule: '
                           || rule_details.rule_id
                           || ' - '
                           || rule_details.rule_title
                           || ' (Due: '
                           || obligation.duedate
                           || ') ';

                l_ruledestinationid := obligation.scheduletargetdestination_id; 
            -----------------------------------------------------------  
            -- Check for existing submission in the current ICSR record matching the rule properties (destination, format, territory, workflow)  
            -- Logic details: Nullified submissions are NOT considered  
            -- The logic traverses through rules and if a mismatch is found, then "continue" is called to jump to next record to check 
            -----------------------------------------------------------  
                begin
                    select
                        master_id,
                        revision,
                        master_approved_revision,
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
                                    subm.master_wf_id = rule_details.child_char255_9
                                and subm.master_orgentity_dest_id = l_ruledestinationid
                                and subm.master_parent_id = l_master_id
                                and upper(t.lv_charval1) = rule_details.rule_report_formats
                                and subm.current_revision = 1
                                and rule_details.rule_territory_id = sub_gxt.gxt_territory_id
                                and nvl(subm.master_deactivated, 0) = 0
                                and ( rule_details.rule_master_type_id = (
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
                        insert into gom_schedule_submission_records_log (
                            instance_id,
                            master_id,
                            revision,
                            rule_master_type,
                            master_orgentity_dest_id,
                            rule_master_type_id,
                            rule_id,
                            rule_title,
                            master_orgentity_id,
                            master_study_id,
                            rule_non_valid,
                            rule_non_valid_tag,
                            rule_lack_of_effect,
                            rule_lack_of_effect_smq,
                            rule_no_return_to_reg,
                            rule_med_confirmed,
                            rule_drug_not_adm,
                            rule_causality,
                            child_char255_18,
                            rule_smq,
                            rule_smq_type,
                            child_char255_35,
                            filterontag,
                            excludeontag,
                            foreign_eu_only,
                            foreign_noneu_only,
                            child_char255_9,
                            child_char4000_3,
                            child_char4000_4,
                            child_char4000_5,
                            child_num_1,
                            rule_listed,
                            rule_unlisted,
                            rule_literature,
                            child_num_24,
                            child_num_4,
                            rule_initial,
                            rule_fu,
                            child_num_7,
                            child_num_8,
                            child_num_10,
                            rule_fatal,
                            rule_lifethreatening,
                            rule_serious,
                            rule_nonserious,
                            rule_preserve_lic,
                            rule_report_formats,
                            rule_territory_id,
                            rule_territory_iso2,
                            duedate,
                            scheduletargetdestination_id,
                            notes,
                            license,
                            license_id,
                            incident_region_id,
                            event_fatal,
                            event_lifethreatening,
                            event_hospitalization,
                            event_disabling,
                            event_congenital,
                            event_other_serious,
                            event,
                            product,
                            unblind,
                            showpiidata,
                            event_id,
                            product_rec_id,
                            event_meddrallt,
                            incident_id,
                            incident_revision,
                            fullfil_exp_criteria,
                            event_llt_code,
                            c_1_1,
                            event_territory_id,
                            icsr_nullify_amend,
                            icsr_study_type,
                            icsr_original_sender,
                            susprod_type,
                            icsr_receipt_date,
                            incident_sender_dest_id,
                            med_confirmed,
                            license_auth_number,
                            product_master_id,
                            log_comment
                        ) values ( p_instance_id,
                                   l_master_id,
                                   l_revision,
                                   rule_details.rule_master_type,
                                   rule_details.master_orgentity_dest_id,
                                   rule_details.rule_master_type_id,
                                   rule_details.rule_id,
                                   rule_details.rule_title,
                                   rule_details.master_orgentity_id,
                                   rule_details.master_study_id,
                                   rule_details.rule_non_valid,
                                   rule_details.rule_non_valid_tag,
                                   rule_details.rule_lack_of_effect,
                                   rule_details.rule_lack_of_effect_smq,
                                   rule_details.rule_no_return_to_reg,
                                   rule_details.rule_med_confirmed,
                                   rule_details.rule_drug_not_adm,
                                   rule_details.rule_causality,
                                   rule_details.child_char255_18,
                                   rule_details.rule_smq,
                                   rule_details.rule_smq_type,
                                   rule_details.child_char255_35,
                                   rule_details.filterontag,
                                   rule_details.excludeontag,
                                   rule_details.foreign_eu_only,
                                   rule_details.foreign_noneu_only,
                                   rule_details.child_char255_9,
                                   rule_details.child_char4000_3,
                                   rule_details.child_char4000_4,
                                   rule_details.child_char4000_5,
                                   rule_details.child_num_1,
                                   rule_details.rule_listed,
                                   rule_details.rule_unlisted,
                                   rule_details.rule_literature,
                                   rule_details.child_num_24,
                                   rule_details.child_num_4,
                                   rule_details.rule_initial,
                                   rule_details.rule_fu,
                                   rule_details.child_num_7,
                                   rule_details.child_num_8,
                                   rule_details.child_num_10,
                                   rule_details.rule_fatal,
                                   rule_details.rule_lifethreatening,
                                   rule_details.rule_serious,
                                   rule_details.rule_nonserious,
                                   rule_details.rule_preserve_lic,
                                   rule_details.rule_report_formats,
                                   rule_details.rule_territory_id,
                                   rule_details.rule_territory_iso2,
                                   obligation.duedate,
                                   obligation.scheduletargetdestination_id,
                                   obligation.notes,
                                   obligation.license,
                                   obligation.license_id,
                                   obligation.incident_region_id,
                                   obligation.event_fatal,
                                   obligation.event_lifethreatening,
                                   obligation.event_hospitalization,
                                   obligation.event_disabling,
                                   obligation.event_congenital,
                                   obligation.event_other_serious,
                                   obligation.event,
                                   obligation.product,
                                   obligation.unblind,
                                   obligation.showpiidata,
                                   obligation.event_id,
                                   obligation.product_rec_id,
                                   obligation.event_meddrallt,
                                   obligation.incident_id,
                                   obligation.incident_revision,
                                   obligation.fullfil_exp_criteria,
                                   obligation.event_llt_code,
                                   obligation.c_1_1,
                                   obligation.event_territory_id,
                                   obligation.icsr_nullify_amend,
                                   obligation.icsr_study_type,
                                   obligation.icsr_original_sender,
                                   obligation.susprod_type,
                                   obligation.icsr_receipt_date,
                                   obligation.incident_sender_dest_id,
                                   obligation.med_confirmed,
                                   obligation.license_auth_number,
                                   obligation.product_master_id,
                                   'INFO: GOM_SCHEDULE_SUBMISSION_RECORDS: '
                                   || l_master_id
                                   || ' Rule: '
                                   || rule_details.rule_id
                                   || '. Skip as submission '
                                   || l_existing_subm_master_id
                                   || ' is already rescheduled' );
                --
                        continue; -- Next! 
                    end if;

                exception
                    when no_data_found then -- No existing submission record for this destination/Format / multiple records found 
                        l_debug := l_debug
                                   || '. '
                                   || 'No unique, existing submission record found.';
                        l_existing_subm_master_id := null;
                        l_existing_subm_revision := null;
                        l_existing_subm_master_approved := null;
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
                        and upper(lv_charval1) = rule_details.rule_report_formats
                        and lv_numval2 = rule_details.child_char255_9
                        and rownum = 1;

                exception
                    when no_data_found then
                        l_subm_master_type := null;
                        l_debug := l_debug
                                   || '. '
                                   || 'No report type found in target workflow for report format '
                                   || rule_details.rule_report_formats
                                   || '. ';

                end;  

                --------------------------------------------------------- 
                -- DOWNGRADE LOGIC -- Downgrade if a previously triggered serious rule no longer applies 
                --------------------------------------------------------- 
                if nvl(rule_details.rule_fatal, 0) = 1
                or nvl(rule_details.rule_lifethreatening, 0) = 1
                or nvl(rule_details.rule_serious, 0) = 1 then
                    l_currruleisserious := 1;
                    l_downgrade_in_scope := 1;
                else
                    l_currruleisserious := 0;
                end if; 

                -----------------------------------------------------------          
                -- No existing submission record / existing record is completed - check if rule is applicable  
                -----------------------------------------------------------  
                -- Check if it is in scope to return the case to the original sender or authority (authority is identified based on the country of the event) 
                if nvl(rule_details.rule_no_return_to_reg, 0) = 0 then -- Exclude if original sender matches the receiver of the rule / or an authority in the event country 

                -- If sender data is present in the case scheduler uses that to determine if it should send back to the same destination. 
                -- If not present it's not sent back if C.1.8.2 = 1 and event country matches rule country.
                    if obligation.incident_sender_dest_id is null then
                        select
                            count(1)
                        into l_temp
                        from
                            dual
                        where  
                        -- Original sender is authority in the country of the event 
                            obligation.event_territory_id in (
                                select
                                    ter.gxt_territory_id
                                from
                                         gom_process_master_x_territory ter
                                    join gom_process_master dest
                                    join view_master_types t on t.type_id = dest.master_type on dest.master_id = ter.gxt_master_id
                                                                                                and dest.revision = ter.gxt_revision
                                                                                                and dest.current_revision = 1
                                                                                                and dest.master_id = l_ruledestinationid
                                                                                                and obligation.icsr_original_sender = 1 -- OBS: Authorities are identified by this type 
                            );

                    else
                        -- Receiver of the rule is identical to the sender of the case 
                        select
                            count(1)
                        into l_temp
                        from
                            dual
                        where
                            l_ruledestinationid = obligation.incident_sender_dest_id;

                    end if;

                    if l_temp > 0 then 
                        --
                        insert into gom_schedule_submission_records_log (
                            instance_id,
                            master_id,
                            revision,
                            rule_master_type,
                            master_orgentity_dest_id,
                            rule_master_type_id,
                            rule_id,
                            rule_title,
                            master_orgentity_id,
                            master_study_id,
                            rule_non_valid,
                            rule_non_valid_tag,
                            rule_lack_of_effect,
                            rule_lack_of_effect_smq,
                            rule_no_return_to_reg,
                            rule_med_confirmed,
                            rule_drug_not_adm,
                            rule_causality,
                            child_char255_18,
                            rule_smq,
                            rule_smq_type,
                            child_char255_35,
                            filterontag,
                            excludeontag,
                            foreign_eu_only,
                            foreign_noneu_only,
                            child_char255_9,
                            child_char4000_3,
                            child_char4000_4,
                            child_char4000_5,
                            child_num_1,
                            rule_listed,
                            rule_unlisted,
                            rule_literature,
                            child_num_24,
                            child_num_4,
                            rule_initial,
                            rule_fu,
                            child_num_7,
                            child_num_8,
                            child_num_10,
                            rule_fatal,
                            rule_lifethreatening,
                            rule_serious,
                            rule_nonserious,
                            rule_preserve_lic,
                            rule_report_formats,
                            rule_territory_id,
                            rule_territory_iso2,
                            duedate,
                            scheduletargetdestination_id,
                            notes,
                            license,
                            license_id,
                            incident_region_id,
                            event_fatal,
                            event_lifethreatening,
                            event_hospitalization,
                            event_disabling,
                            event_congenital,
                            event_other_serious,
                            event,
                            product,
                            unblind,
                            showpiidata,
                            event_id,
                            product_rec_id,
                            event_meddrallt,
                            incident_id,
                            incident_revision,
                            fullfil_exp_criteria,
                            event_llt_code,
                            c_1_1,
                            event_territory_id,
                            icsr_nullify_amend,
                            icsr_study_type,
                            icsr_original_sender,
                            susprod_type,
                            icsr_receipt_date,
                            incident_sender_dest_id,
                            med_confirmed,
                            license_auth_number,
                            product_master_id,
                            log_comment
                        ) values ( p_instance_id,
                                   l_master_id,
                                   l_revision,
                                   rule_details.rule_master_type,
                                   rule_details.master_orgentity_dest_id,
                                   rule_details.rule_master_type_id,
                                   rule_details.rule_id,
                                   rule_details.rule_title,
                                   rule_details.master_orgentity_id,
                                   rule_details.master_study_id,
                                   rule_details.rule_non_valid,
                                   rule_details.rule_non_valid_tag,
                                   rule_details.rule_lack_of_effect,
                                   rule_details.rule_lack_of_effect_smq,
                                   rule_details.rule_no_return_to_reg,
                                   rule_details.rule_med_confirmed,
                                   rule_details.rule_drug_not_adm,
                                   rule_details.rule_causality,
                                   rule_details.child_char255_18,
                                   rule_details.rule_smq,
                                   rule_details.rule_smq_type,
                                   rule_details.child_char255_35,
                                   rule_details.filterontag,
                                   rule_details.excludeontag,
                                   rule_details.foreign_eu_only,
                                   rule_details.foreign_noneu_only,
                                   rule_details.child_char255_9,
                                   rule_details.child_char4000_3,
                                   rule_details.child_char4000_4,
                                   rule_details.child_char4000_5,
                                   rule_details.child_num_1,
                                   rule_details.rule_listed,
                                   rule_details.rule_unlisted,
                                   rule_details.rule_literature,
                                   rule_details.child_num_24,
                                   rule_details.child_num_4,
                                   rule_details.rule_initial,
                                   rule_details.rule_fu,
                                   rule_details.child_num_7,
                                   rule_details.child_num_8,
                                   rule_details.child_num_10,
                                   rule_details.rule_fatal,
                                   rule_details.rule_lifethreatening,
                                   rule_details.rule_serious,
                                   rule_details.rule_nonserious,
                                   rule_details.rule_preserve_lic,
                                   rule_details.rule_report_formats,
                                   rule_details.rule_territory_id,
                                   rule_details.rule_territory_iso2,
                                   obligation.duedate,
                                   obligation.scheduletargetdestination_id,
                                   obligation.notes,
                                   obligation.license,
                                   obligation.license_id,
                                   obligation.incident_region_id,
                                   obligation.event_fatal,
                                   obligation.event_lifethreatening,
                                   obligation.event_hospitalization,
                                   obligation.event_disabling,
                                   obligation.event_congenital,
                                   obligation.event_other_serious,
                                   obligation.event,
                                   obligation.product,
                                   obligation.unblind,
                                   obligation.showpiidata,
                                   obligation.event_id,
                                   obligation.product_rec_id,
                                   obligation.event_meddrallt,
                                   obligation.incident_id,
                                   obligation.incident_revision,
                                   obligation.fullfil_exp_criteria,
                                   obligation.event_llt_code,
                                   obligation.c_1_1,
                                   obligation.event_territory_id,
                                   obligation.icsr_nullify_amend,
                                   obligation.icsr_study_type,
                                   obligation.icsr_original_sender,
                                   obligation.susprod_type,
                                   obligation.icsr_receipt_date,
                                   obligation.incident_sender_dest_id,
                                   obligation.med_confirmed,
                                   obligation.license_auth_number,
                                   obligation.product_master_id,
                                   l_debug || 'INFO: GOM_SCHEDULE_SUBMISSION_RECORDS: Mismatch: Do not return case to the original sender (original authority or sender)'
                                   );
                        --
						 --Clear downgrade flag for downgrade if sender changes between versions CUST-709
                        update gom_process_child
                        set
                            child_num_10 = null
                        where
                                page_id = 116
                            and child_id = l_existing_subm_master_id
                            and child_revision = l_existing_subm_revision;

                        continue;
                    end if;

                end if;   

                -- foreign EU region check  
                if nvl(rule_details.foreign_eu_only, 0) = 1
                or nvl(rule_details.foreign_noneu_only, 0) = 1 then
                    if
                        nvl(rule_details.foreign_eu_only, 0) = 1
                        and nvl(obligation.incident_region_id, 0) <> 1
                    then
                        --
                        insert into gom_schedule_submission_records_log (
                            instance_id,
                            master_id,
                            revision,
                            rule_master_type,
                            master_orgentity_dest_id,
                            rule_master_type_id,
                            rule_id,
                            rule_title,
                            master_orgentity_id,
                            master_study_id,
                            rule_non_valid,
                            rule_non_valid_tag,
                            rule_lack_of_effect,
                            rule_lack_of_effect_smq,
                            rule_no_return_to_reg,
                            rule_med_confirmed,
                            rule_drug_not_adm,
                            rule_causality,
                            child_char255_18,
                            rule_smq,
                            rule_smq_type,
                            child_char255_35,
                            filterontag,
                            excludeontag,
                            foreign_eu_only,
                            foreign_noneu_only,
                            child_char255_9,
                            child_char4000_3,
                            child_char4000_4,
                            child_char4000_5,
                            child_num_1,
                            rule_listed,
                            rule_unlisted,
                            rule_literature,
                            child_num_24,
                            child_num_4,
                            rule_initial,
                            rule_fu,
                            child_num_7,
                            child_num_8,
                            child_num_10,
                            rule_fatal,
                            rule_lifethreatening,
                            rule_serious,
                            rule_nonserious,
                            rule_preserve_lic,
                            rule_report_formats,
                            rule_territory_id,
                            rule_territory_iso2,
                            duedate,
                            scheduletargetdestination_id,
                            notes,
                            license,
                            license_id,
                            incident_region_id,
                            event_fatal,
                            event_lifethreatening,
                            event_hospitalization,
                            event_disabling,
                            event_congenital,
                            event_other_serious,
                            event,
                            product,
                            unblind,
                            showpiidata,
                            event_id,
                            product_rec_id,
                            event_meddrallt,
                            incident_id,
                            incident_revision,
                            fullfil_exp_criteria,
                            event_llt_code,
                            c_1_1,
                            event_territory_id,
                            icsr_nullify_amend,
                            icsr_study_type,
                            icsr_original_sender,
                            susprod_type,
                            icsr_receipt_date,
                            incident_sender_dest_id,
                            med_confirmed,
                            license_auth_number,
                            product_master_id,
                            log_comment
                        ) values ( p_instance_id,
                                   l_master_id,
                                   l_revision,
                                   rule_details.rule_master_type,
                                   rule_details.master_orgentity_dest_id,
                                   rule_details.rule_master_type_id,
                                   rule_details.rule_id,
                                   rule_details.rule_title,
                                   rule_details.master_orgentity_id,
                                   rule_details.master_study_id,
                                   rule_details.rule_non_valid,
                                   rule_details.rule_non_valid_tag,
                                   rule_details.rule_lack_of_effect,
                                   rule_details.rule_lack_of_effect_smq,
                                   rule_details.rule_no_return_to_reg,
                                   rule_details.rule_med_confirmed,
                                   rule_details.rule_drug_not_adm,
                                   rule_details.rule_causality,
                                   rule_details.child_char255_18,
                                   rule_details.rule_smq,
                                   rule_details.rule_smq_type,
                                   rule_details.child_char255_35,
                                   rule_details.filterontag,
                                   rule_details.excludeontag,
                                   rule_details.foreign_eu_only,
                                   rule_details.foreign_noneu_only,
                                   rule_details.child_char255_9,
                                   rule_details.child_char4000_3,
                                   rule_details.child_char4000_4,
                                   rule_details.child_char4000_5,
                                   rule_details.child_num_1,
                                   rule_details.rule_listed,
                                   rule_details.rule_unlisted,
                                   rule_details.rule_literature,
                                   rule_details.child_num_24,
                                   rule_details.child_num_4,
                                   rule_details.rule_initial,
                                   rule_details.rule_fu,
                                   rule_details.child_num_7,
                                   rule_details.child_num_8,
                                   rule_details.child_num_10,
                                   rule_details.rule_fatal,
                                   rule_details.rule_lifethreatening,
                                   rule_details.rule_serious,
                                   rule_details.rule_nonserious,
                                   rule_details.rule_preserve_lic,
                                   rule_details.rule_report_formats,
                                   rule_details.rule_territory_id,
                                   rule_details.rule_territory_iso2,
                                   obligation.duedate,
                                   obligation.scheduletargetdestination_id,
                                   obligation.notes,
                                   obligation.license,
                                   obligation.license_id,
                                   obligation.incident_region_id,
                                   obligation.event_fatal,
                                   obligation.event_lifethreatening,
                                   obligation.event_hospitalization,
                                   obligation.event_disabling,
                                   obligation.event_congenital,
                                   obligation.event_other_serious,
                                   obligation.event,
                                   obligation.product,
                                   obligation.unblind,
                                   obligation.showpiidata,
                                   obligation.event_id,
                                   obligation.product_rec_id,
                                   obligation.event_meddrallt,
                                   obligation.incident_id,
                                   obligation.incident_revision,
                                   obligation.fullfil_exp_criteria,
                                   obligation.event_llt_code,
                                   obligation.c_1_1,
                                   obligation.event_territory_id,
                                   obligation.icsr_nullify_amend,
                                   obligation.icsr_study_type,
                                   obligation.icsr_original_sender,
                                   obligation.susprod_type,
                                   obligation.icsr_receipt_date,
                                   obligation.incident_sender_dest_id,
                                   obligation.med_confirmed,
                                   obligation.license_auth_number,
                                   obligation.product_master_id,
                                   l_debug || 'INFO: GOM_SCHEDULE_SUBMISSION_RECORDS: Mismatch: EU foreign cases only is not matching the license'
                                   );
                        --
                        continue;
                    end if;

                    if
                        nvl(rule_details.foreign_noneu_only, 0) = 1
                        and nvl(obligation.incident_region_id, 0) = 1
                    then
                        --
                        insert into gom_schedule_submission_records_log (
                            instance_id,
                            master_id,
                            revision,
                            rule_master_type,
                            master_orgentity_dest_id,
                            rule_master_type_id,
                            rule_id,
                            rule_title,
                            master_orgentity_id,
                            master_study_id,
                            rule_non_valid,
                            rule_non_valid_tag,
                            rule_lack_of_effect,
                            rule_lack_of_effect_smq,
                            rule_no_return_to_reg,
                            rule_med_confirmed,
                            rule_drug_not_adm,
                            rule_causality,
                            child_char255_18,
                            rule_smq,
                            rule_smq_type,
                            child_char255_35,
                            filterontag,
                            excludeontag,
                            foreign_eu_only,
                            foreign_noneu_only,
                            child_char255_9,
                            child_char4000_3,
                            child_char4000_4,
                            child_char4000_5,
                            child_num_1,
                            rule_listed,
                            rule_unlisted,
                            rule_literature,
                            child_num_24,
                            child_num_4,
                            rule_initial,
                            rule_fu,
                            child_num_7,
                            child_num_8,
                            child_num_10,
                            rule_fatal,
                            rule_lifethreatening,
                            rule_serious,
                            rule_nonserious,
                            rule_preserve_lic,
                            rule_report_formats,
                            rule_territory_id,
                            rule_territory_iso2,
                            duedate,
                            scheduletargetdestination_id,
                            notes,
                            license,
                            license_id,
                            incident_region_id,
                            event_fatal,
                            event_lifethreatening,
                            event_hospitalization,
                            event_disabling,
                            event_congenital,
                            event_other_serious,
                            event,
                            product,
                            unblind,
                            showpiidata,
                            event_id,
                            product_rec_id,
                            event_meddrallt,
                            incident_id,
                            incident_revision,
                            fullfil_exp_criteria,
                            event_llt_code,
                            c_1_1,
                            event_territory_id,
                            icsr_nullify_amend,
                            icsr_study_type,
                            icsr_original_sender,
                            susprod_type,
                            icsr_receipt_date,
                            incident_sender_dest_id,
                            med_confirmed,
                            license_auth_number,
                            product_master_id,
                            log_comment
                        ) values ( p_instance_id,
                                   l_master_id,
                                   l_revision,
                                   rule_details.rule_master_type,
                                   rule_details.master_orgentity_dest_id,
                                   rule_details.rule_master_type_id,
                                   rule_details.rule_id,
                                   rule_details.rule_title,
                                   rule_details.master_orgentity_id,
                                   rule_details.master_study_id,
                                   rule_details.rule_non_valid,
                                   rule_details.rule_non_valid_tag,
                                   rule_details.rule_lack_of_effect,
                                   rule_details.rule_lack_of_effect_smq,
                                   rule_details.rule_no_return_to_reg,
                                   rule_details.rule_med_confirmed,
                                   rule_details.rule_drug_not_adm,
                                   rule_details.rule_causality,
                                   rule_details.child_char255_18,
                                   rule_details.rule_smq,
                                   rule_details.rule_smq_type,
                                   rule_details.child_char255_35,
                                   rule_details.filterontag,
                                   rule_details.excludeontag,
                                   rule_details.foreign_eu_only,
                                   rule_details.foreign_noneu_only,
                                   rule_details.child_char255_9,
                                   rule_details.child_char4000_3,
                                   rule_details.child_char4000_4,
                                   rule_details.child_char4000_5,
                                   rule_details.child_num_1,
                                   rule_details.rule_listed,
                                   rule_details.rule_unlisted,
                                   rule_details.rule_literature,
                                   rule_details.child_num_24,
                                   rule_details.child_num_4,
                                   rule_details.rule_initial,
                                   rule_details.rule_fu,
                                   rule_details.child_num_7,
                                   rule_details.child_num_8,
                                   rule_details.child_num_10,
                                   rule_details.rule_fatal,
                                   rule_details.rule_lifethreatening,
                                   rule_details.rule_serious,
                                   rule_details.rule_nonserious,
                                   rule_details.rule_preserve_lic,
                                   rule_details.rule_report_formats,
                                   rule_details.rule_territory_id,
                                   rule_details.rule_territory_iso2,
                                   obligation.duedate,
                                   obligation.scheduletargetdestination_id,
                                   obligation.notes,
                                   obligation.license,
                                   obligation.license_id,
                                   obligation.incident_region_id,
                                   obligation.event_fatal,
                                   obligation.event_lifethreatening,
                                   obligation.event_hospitalization,
                                   obligation.event_disabling,
                                   obligation.event_congenital,
                                   obligation.event_other_serious,
                                   obligation.event,
                                   obligation.product,
                                   obligation.unblind,
                                   obligation.showpiidata,
                                   obligation.event_id,
                                   obligation.product_rec_id,
                                   obligation.event_meddrallt,
                                   obligation.incident_id,
                                   obligation.incident_revision,
                                   obligation.fullfil_exp_criteria,
                                   obligation.event_llt_code,
                                   obligation.c_1_1,
                                   obligation.event_territory_id,
                                   obligation.icsr_nullify_amend,
                                   obligation.icsr_study_type,
                                   obligation.icsr_original_sender,
                                   obligation.susprod_type,
                                   obligation.icsr_receipt_date,
                                   obligation.incident_sender_dest_id,
                                   obligation.med_confirmed,
                                   obligation.license_auth_number,
                                   obligation.product_master_id,
                                   l_debug || 'INFO: GOM_SCHEDULE_SUBMISSION_RECORDS: Mismatch: Foreign non-EU licenses rule not matched'
                                   );
                        --
                        continue;
                    end if;

                end if;  

                -- SQM search 
                l_temp := 0;
                if rule_details.rule_smq is not null then
                    select
                        count(1)
                    into l_temp
                    from
                             meddra_low_level_term llt
                        join meddra_x_collection c on llt.pt_code = c.meddra_pt_code
                        join gom_process_master  m on m.master_id = c.collection_id
                                                     and m.revision = c.collection_revision
                    where
                            llt.llt_code = obligation.event_llt_code
                        and c.collection_id = rule_details.rule_smq
                        and m.current_revision = 1; 

                -- Only schedule on selected SMQ 
                    if
                        rule_details.rule_smq_type = 1
                        and l_temp > 0
                    then
                        null; -- All good, continue 

                    -- Do NOT schedule on selected SMQ 
                    elsif
                        l_temp = 0
                        and rule_details.rule_smq_type = 0
                    then
                        null; -- all good, continue 
                    else  
                        --
                        insert into gom_schedule_submission_records_log (
                            instance_id,
                            master_id,
                            revision,
                            rule_master_type,
                            master_orgentity_dest_id,
                            rule_master_type_id,
                            rule_id,
                            rule_title,
                            master_orgentity_id,
                            master_study_id,
                            rule_non_valid,
                            rule_non_valid_tag,
                            rule_lack_of_effect,
                            rule_lack_of_effect_smq,
                            rule_no_return_to_reg,
                            rule_med_confirmed,
                            rule_drug_not_adm,
                            rule_causality,
                            child_char255_18,
                            rule_smq,
                            rule_smq_type,
                            child_char255_35,
                            filterontag,
                            excludeontag,
                            foreign_eu_only,
                            foreign_noneu_only,
                            child_char255_9,
                            child_char4000_3,
                            child_char4000_4,
                            child_char4000_5,
                            child_num_1,
                            rule_listed,
                            rule_unlisted,
                            rule_literature,
                            child_num_24,
                            child_num_4,
                            rule_initial,
                            rule_fu,
                            child_num_7,
                            child_num_8,
                            child_num_10,
                            rule_fatal,
                            rule_lifethreatening,
                            rule_serious,
                            rule_nonserious,
                            rule_preserve_lic,
                            rule_report_formats,
                            rule_territory_id,
                            rule_territory_iso2,
                            duedate,
                            scheduletargetdestination_id,
                            notes,
                            license,
                            license_id,
                            incident_region_id,
                            event_fatal,
                            event_lifethreatening,
                            event_hospitalization,
                            event_disabling,
                            event_congenital,
                            event_other_serious,
                            event,
                            product,
                            unblind,
                            showpiidata,
                            event_id,
                            product_rec_id,
                            event_meddrallt,
                            incident_id,
                            incident_revision,
                            fullfil_exp_criteria,
                            event_llt_code,
                            c_1_1,
                            event_territory_id,
                            icsr_nullify_amend,
                            icsr_study_type,
                            icsr_original_sender,
                            susprod_type,
                            icsr_receipt_date,
                            incident_sender_dest_id,
                            med_confirmed,
                            license_auth_number,
                            product_master_id,
                            log_comment
                        ) values ( p_instance_id,
                                   l_master_id,
                                   l_revision,
                                   rule_details.rule_master_type,
                                   rule_details.master_orgentity_dest_id,
                                   rule_details.rule_master_type_id,
                                   rule_details.rule_id,
                                   rule_details.rule_title,
                                   rule_details.master_orgentity_id,
                                   rule_details.master_study_id,
                                   rule_details.rule_non_valid,
                                   rule_details.rule_non_valid_tag,
                                   rule_details.rule_lack_of_effect,
                                   rule_details.rule_lack_of_effect_smq,
                                   rule_details.rule_no_return_to_reg,
                                   rule_details.rule_med_confirmed,
                                   rule_details.rule_drug_not_adm,
                                   rule_details.rule_causality,
                                   rule_details.child_char255_18,
                                   rule_details.rule_smq,
                                   rule_details.rule_smq_type,
                                   rule_details.child_char255_35,
                                   rule_details.filterontag,
                                   rule_details.excludeontag,
                                   rule_details.foreign_eu_only,
                                   rule_details.foreign_noneu_only,
                                   rule_details.child_char255_9,
                                   rule_details.child_char4000_3,
                                   rule_details.child_char4000_4,
                                   rule_details.child_char4000_5,
                                   rule_details.child_num_1,
                                   rule_details.rule_listed,
                                   rule_details.rule_unlisted,
                                   rule_details.rule_literature,
                                   rule_details.child_num_24,
                                   rule_details.child_num_4,
                                   rule_details.rule_initial,
                                   rule_details.rule_fu,
                                   rule_details.child_num_7,
                                   rule_details.child_num_8,
                                   rule_details.child_num_10,
                                   rule_details.rule_fatal,
                                   rule_details.rule_lifethreatening,
                                   rule_details.rule_serious,
                                   rule_details.rule_nonserious,
                                   rule_details.rule_preserve_lic,
                                   rule_details.rule_report_formats,
                                   rule_details.rule_territory_id,
                                   rule_details.rule_territory_iso2,
                                   obligation.duedate,
                                   obligation.scheduletargetdestination_id,
                                   obligation.notes,
                                   obligation.license,
                                   obligation.license_id,
                                   obligation.incident_region_id,
                                   obligation.event_fatal,
                                   obligation.event_lifethreatening,
                                   obligation.event_hospitalization,
                                   obligation.event_disabling,
                                   obligation.event_congenital,
                                   obligation.event_other_serious,
                                   obligation.event,
                                   obligation.product,
                                   obligation.unblind,
                                   obligation.showpiidata,
                                   obligation.event_id,
                                   obligation.product_rec_id,
                                   obligation.event_meddrallt,
                                   obligation.incident_id,
                                   obligation.incident_revision,
                                   obligation.fullfil_exp_criteria,
                                   obligation.event_llt_code,
                                   obligation.c_1_1,
                                   obligation.event_territory_id,
                                   obligation.icsr_nullify_amend,
                                   obligation.icsr_study_type,
                                   obligation.icsr_original_sender,
                                   obligation.susprod_type,
                                   obligation.icsr_receipt_date,
                                   obligation.incident_sender_dest_id,
                                   obligation.med_confirmed,
                                   obligation.license_auth_number,
                                   obligation.product_master_id,
                                   l_debug || 'INFO: GOM_SCHEDULE_SUBMISSION_RECORDS: Mismatch: SQM search failed' );
                        --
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
                if rule_details.filterontag is not null then
                    select
                        count(1)
                    into l_tagmatchcount
                    from
                        gom_process_master_x_keywords
                    where
                            master_id = obligation.incident_id
                        and keyword in (
                            select
                                regexp_substr(rule_details.filterontag, '[^:]+', 1, level)
                            from
                                dual
                            connect by
                                regexp_substr(rule_details.filterontag, '[^:]+', 1, level) is not null
                        );

                    if l_tagmatchcount = 0 then
                        --
                        insert into gom_schedule_submission_records_log (
                            instance_id,
                            master_id,
                            revision,
                            rule_master_type,
                            master_orgentity_dest_id,
                            rule_master_type_id,
                            rule_id,
                            rule_title,
                            master_orgentity_id,
                            master_study_id,
                            rule_non_valid,
                            rule_non_valid_tag,
                            rule_lack_of_effect,
                            rule_lack_of_effect_smq,
                            rule_no_return_to_reg,
                            rule_med_confirmed,
                            rule_drug_not_adm,
                            rule_causality,
                            child_char255_18,
                            rule_smq,
                            rule_smq_type,
                            child_char255_35,
                            filterontag,
                            excludeontag,
                            foreign_eu_only,
                            foreign_noneu_only,
                            child_char255_9,
                            child_char4000_3,
                            child_char4000_4,
                            child_char4000_5,
                            child_num_1,
                            rule_listed,
                            rule_unlisted,
                            rule_literature,
                            child_num_24,
                            child_num_4,
                            rule_initial,
                            rule_fu,
                            child_num_7,
                            child_num_8,
                            child_num_10,
                            rule_fatal,
                            rule_lifethreatening,
                            rule_serious,
                            rule_nonserious,
                            rule_preserve_lic,
                            rule_report_formats,
                            rule_territory_id,
                            rule_territory_iso2,
                            duedate,
                            scheduletargetdestination_id,
                            notes,
                            license,
                            license_id,
                            incident_region_id,
                            event_fatal,
                            event_lifethreatening,
                            event_hospitalization,
                            event_disabling,
                            event_congenital,
                            event_other_serious,
                            event,
                            product,
                            unblind,
                            showpiidata,
                            event_id,
                            product_rec_id,
                            event_meddrallt,
                            incident_id,
                            incident_revision,
                            fullfil_exp_criteria,
                            event_llt_code,
                            c_1_1,
                            event_territory_id,
                            icsr_nullify_amend,
                            icsr_study_type,
                            icsr_original_sender,
                            susprod_type,
                            icsr_receipt_date,
                            incident_sender_dest_id,
                            med_confirmed,
                            license_auth_number,
                            product_master_id,
                            log_comment
                        ) values ( p_instance_id,
                                   l_master_id,
                                   l_revision,
                                   rule_details.rule_master_type,
                                   rule_details.master_orgentity_dest_id,
                                   rule_details.rule_master_type_id,
                                   rule_details.rule_id,
                                   rule_details.rule_title,
                                   rule_details.master_orgentity_id,
                                   rule_details.master_study_id,
                                   rule_details.rule_non_valid,
                                   rule_details.rule_non_valid_tag,
                                   rule_details.rule_lack_of_effect,
                                   rule_details.rule_lack_of_effect_smq,
                                   rule_details.rule_no_return_to_reg,
                                   rule_details.rule_med_confirmed,
                                   rule_details.rule_drug_not_adm,
                                   rule_details.rule_causality,
                                   rule_details.child_char255_18,
                                   rule_details.rule_smq,
                                   rule_details.rule_smq_type,
                                   rule_details.child_char255_35,
                                   rule_details.filterontag,
                                   rule_details.excludeontag,
                                   rule_details.foreign_eu_only,
                                   rule_details.foreign_noneu_only,
                                   rule_details.child_char255_9,
                                   rule_details.child_char4000_3,
                                   rule_details.child_char4000_4,
                                   rule_details.child_char4000_5,
                                   rule_details.child_num_1,
                                   rule_details.rule_listed,
                                   rule_details.rule_unlisted,
                                   rule_details.rule_literature,
                                   rule_details.child_num_24,
                                   rule_details.child_num_4,
                                   rule_details.rule_initial,
                                   rule_details.rule_fu,
                                   rule_details.child_num_7,
                                   rule_details.child_num_8,
                                   rule_details.child_num_10,
                                   rule_details.rule_fatal,
                                   rule_details.rule_lifethreatening,
                                   rule_details.rule_serious,
                                   rule_details.rule_nonserious,
                                   rule_details.rule_preserve_lic,
                                   rule_details.rule_report_formats,
                                   rule_details.rule_territory_id,
                                   rule_details.rule_territory_iso2,
                                   obligation.duedate,
                                   obligation.scheduletargetdestination_id,
                                   obligation.notes,
                                   obligation.license,
                                   obligation.license_id,
                                   obligation.incident_region_id,
                                   obligation.event_fatal,
                                   obligation.event_lifethreatening,
                                   obligation.event_hospitalization,
                                   obligation.event_disabling,
                                   obligation.event_congenital,
                                   obligation.event_other_serious,
                                   obligation.event,
                                   obligation.product,
                                   obligation.unblind,
                                   obligation.showpiidata,
                                   obligation.event_id,
                                   obligation.product_rec_id,
                                   obligation.event_meddrallt,
                                   obligation.incident_id,
                                   obligation.incident_revision,
                                   obligation.fullfil_exp_criteria,
                                   obligation.event_llt_code,
                                   obligation.c_1_1,
                                   obligation.event_territory_id,
                                   obligation.icsr_nullify_amend,
                                   obligation.icsr_study_type,
                                   obligation.icsr_original_sender,
                                   obligation.susprod_type,
                                   obligation.icsr_receipt_date,
                                   obligation.incident_sender_dest_id,
                                   obligation.med_confirmed,
                                   obligation.license_auth_number,
                                   obligation.product_master_id,
                                   l_debug || 'INFO: GOM_SCHEDULE_SUBMISSION_RECORDS: Case does not include the requried tag ' );
                        --
                        continue; -- Exclude due to missing tags
                    end if;

                end if;

                -- Tags
                if rule_details.excludeontag is not null then
                    select
                        count(1)
                    into l_tagmatchcount
                    from
                        gom_process_master_x_keywords
                    where
                            master_id = obligation.incident_id
                        and keyword in (
                            select
                                regexp_substr(rule_details.excludeontag, '[^:]+', 1, level)
                            from
                                dual
                            connect by
                                regexp_substr(rule_details.excludeontag, '[^:]+', 1, level) is not null
                        );

                    if l_tagmatchcount > 0 then
                        --
                        insert into gom_schedule_submission_records_log (
                            instance_id,
                            master_id,
                            revision,
                            rule_master_type,
                            master_orgentity_dest_id,
                            rule_master_type_id,
                            rule_id,
                            rule_title,
                            master_orgentity_id,
                            master_study_id,
                            rule_non_valid,
                            rule_non_valid_tag,
                            rule_lack_of_effect,
                            rule_lack_of_effect_smq,
                            rule_no_return_to_reg,
                            rule_med_confirmed,
                            rule_drug_not_adm,
                            rule_causality,
                            child_char255_18,
                            rule_smq,
                            rule_smq_type,
                            child_char255_35,
                            filterontag,
                            excludeontag,
                            foreign_eu_only,
                            foreign_noneu_only,
                            child_char255_9,
                            child_char4000_3,
                            child_char4000_4,
                            child_char4000_5,
                            child_num_1,
                            rule_listed,
                            rule_unlisted,
                            rule_literature,
                            child_num_24,
                            child_num_4,
                            rule_initial,
                            rule_fu,
                            child_num_7,
                            child_num_8,
                            child_num_10,
                            rule_fatal,
                            rule_lifethreatening,
                            rule_serious,
                            rule_nonserious,
                            rule_preserve_lic,
                            rule_report_formats,
                            rule_territory_id,
                            rule_territory_iso2,
                            duedate,
                            scheduletargetdestination_id,
                            notes,
                            license,
                            license_id,
                            incident_region_id,
                            event_fatal,
                            event_lifethreatening,
                            event_hospitalization,
                            event_disabling,
                            event_congenital,
                            event_other_serious,
                            event,
                            product,
                            unblind,
                            showpiidata,
                            event_id,
                            product_rec_id,
                            event_meddrallt,
                            incident_id,
                            incident_revision,
                            fullfil_exp_criteria,
                            event_llt_code,
                            c_1_1,
                            event_territory_id,
                            icsr_nullify_amend,
                            icsr_study_type,
                            icsr_original_sender,
                            susprod_type,
                            icsr_receipt_date,
                            incident_sender_dest_id,
                            med_confirmed,
                            license_auth_number,
                            product_master_id,
                            log_comment
                        ) values ( p_instance_id,
                                   l_master_id,
                                   l_revision,
                                   rule_details.rule_master_type,
                                   rule_details.master_orgentity_dest_id,
                                   rule_details.rule_master_type_id,
                                   rule_details.rule_id,
                                   rule_details.rule_title,
                                   rule_details.master_orgentity_id,
                                   rule_details.master_study_id,
                                   rule_details.rule_non_valid,
                                   rule_details.rule_non_valid_tag,
                                   rule_details.rule_lack_of_effect,
                                   rule_details.rule_lack_of_effect_smq,
                                   rule_details.rule_no_return_to_reg,
                                   rule_details.rule_med_confirmed,
                                   rule_details.rule_drug_not_adm,
                                   rule_details.rule_causality,
                                   rule_details.child_char255_18,
                                   rule_details.rule_smq,
                                   rule_details.rule_smq_type,
                                   rule_details.child_char255_35,
                                   rule_details.filterontag,
                                   rule_details.excludeontag,
                                   rule_details.foreign_eu_only,
                                   rule_details.foreign_noneu_only,
                                   rule_details.child_char255_9,
                                   rule_details.child_char4000_3,
                                   rule_details.child_char4000_4,
                                   rule_details.child_char4000_5,
                                   rule_details.child_num_1,
                                   rule_details.rule_listed,
                                   rule_details.rule_unlisted,
                                   rule_details.rule_literature,
                                   rule_details.child_num_24,
                                   rule_details.child_num_4,
                                   rule_details.rule_initial,
                                   rule_details.rule_fu,
                                   rule_details.child_num_7,
                                   rule_details.child_num_8,
                                   rule_details.child_num_10,
                                   rule_details.rule_fatal,
                                   rule_details.rule_lifethreatening,
                                   rule_details.rule_serious,
                                   rule_details.rule_nonserious,
                                   rule_details.rule_preserve_lic,
                                   rule_details.rule_report_formats,
                                   rule_details.rule_territory_id,
                                   rule_details.rule_territory_iso2,
                                   obligation.duedate,
                                   obligation.scheduletargetdestination_id,
                                   obligation.notes,
                                   obligation.license,
                                   obligation.license_id,
                                   obligation.incident_region_id,
                                   obligation.event_fatal,
                                   obligation.event_lifethreatening,
                                   obligation.event_hospitalization,
                                   obligation.event_disabling,
                                   obligation.event_congenital,
                                   obligation.event_other_serious,
                                   obligation.event,
                                   obligation.product,
                                   obligation.unblind,
                                   obligation.showpiidata,
                                   obligation.event_id,
                                   obligation.product_rec_id,
                                   obligation.event_meddrallt,
                                   obligation.incident_id,
                                   obligation.incident_revision,
                                   obligation.fullfil_exp_criteria,
                                   obligation.event_llt_code,
                                   obligation.c_1_1,
                                   obligation.event_territory_id,
                                   obligation.icsr_nullify_amend,
                                   obligation.icsr_study_type,
                                   obligation.icsr_original_sender,
                                   obligation.susprod_type,
                                   obligation.icsr_receipt_date,
                                   obligation.incident_sender_dest_id,
                                   obligation.med_confirmed,
                                   obligation.license_auth_number,
                                   obligation.product_master_id,
                                   l_debug || 'INFO: GOM_SCHEDULE_SUBMISSION_RECORDS: Case contains an exlusion tag - rule skipped and downgrade ignored..'
                                   );
                        --

                        -- Skip downgrade for this rule (HLP-7079)
                        update gom_process_child c
                        set
                            c.child_num_10 = null -- Clear downgrade flag 
                        where
                                nvl(c.child_num_21, 0) = 0 -- Do not flag already downgraded submissions                            
                            and c.page_id = 116 -- Submissions 
                            and c.child_num_20 = rule_details.rule_id
                            and ( c.child_id, child_revision ) in (
                                select
                                    master_id, revision
                                from
                                    gom_process_master
                                where
                                        current_revision = 1
                                    and master_parent_id = l_master_id
                            ); -- Only skip downgrade for the current rule being evaluated.
                        continue; -- Exclude due to non-allowed tags
                    end if;

                end if;

                -- Medically confirmation 
                if
                    nvl(obligation.med_confirmed, 'false') != 'true'
                    and rule_details.rule_med_confirmed = 1
                then 
                    --
                    insert into gom_schedule_submission_records_log (
                        instance_id,
                        master_id,
                        revision,
                        rule_master_type,
                        master_orgentity_dest_id,
                        rule_master_type_id,
                        rule_id,
                        rule_title,
                        master_orgentity_id,
                        master_study_id,
                        rule_non_valid,
                        rule_non_valid_tag,
                        rule_lack_of_effect,
                        rule_lack_of_effect_smq,
                        rule_no_return_to_reg,
                        rule_med_confirmed,
                        rule_drug_not_adm,
                        rule_causality,
                        child_char255_18,
                        rule_smq,
                        rule_smq_type,
                        child_char255_35,
                        filterontag,
                        excludeontag,
                        foreign_eu_only,
                        foreign_noneu_only,
                        child_char255_9,
                        child_char4000_3,
                        child_char4000_4,
                        child_char4000_5,
                        child_num_1,
                        rule_listed,
                        rule_unlisted,
                        rule_literature,
                        child_num_24,
                        child_num_4,
                        rule_initial,
                        rule_fu,
                        child_num_7,
                        child_num_8,
                        child_num_10,
                        rule_fatal,
                        rule_lifethreatening,
                        rule_serious,
                        rule_nonserious,
                        rule_preserve_lic,
                        rule_report_formats,
                        rule_territory_id,
                        rule_territory_iso2,
                        duedate,
                        scheduletargetdestination_id,
                        notes,
                        license,
                        license_id,
                        incident_region_id,
                        event_fatal,
                        event_lifethreatening,
                        event_hospitalization,
                        event_disabling,
                        event_congenital,
                        event_other_serious,
                        event,
                        product,
                        unblind,
                        showpiidata,
                        event_id,
                        product_rec_id,
                        event_meddrallt,
                        incident_id,
                        incident_revision,
                        fullfil_exp_criteria,
                        event_llt_code,
                        c_1_1,
                        event_territory_id,
                        icsr_nullify_amend,
                        icsr_study_type,
                        icsr_original_sender,
                        susprod_type,
                        icsr_receipt_date,
                        incident_sender_dest_id,
                        med_confirmed,
                        license_auth_number,
                        product_master_id,
                        log_comment
                    ) values ( p_instance_id,
                               l_master_id,
                               l_revision,
                               rule_details.rule_master_type,
                               rule_details.master_orgentity_dest_id,
                               rule_details.rule_master_type_id,
                               rule_details.rule_id,
                               rule_details.rule_title,
                               rule_details.master_orgentity_id,
                               rule_details.master_study_id,
                               rule_details.rule_non_valid,
                               rule_details.rule_non_valid_tag,
                               rule_details.rule_lack_of_effect,
                               rule_details.rule_lack_of_effect_smq,
                               rule_details.rule_no_return_to_reg,
                               rule_details.rule_med_confirmed,
                               rule_details.rule_drug_not_adm,
                               rule_details.rule_causality,
                               rule_details.child_char255_18,
                               rule_details.rule_smq,
                               rule_details.rule_smq_type,
                               rule_details.child_char255_35,
                               rule_details.filterontag,
                               rule_details.excludeontag,
                               rule_details.foreign_eu_only,
                               rule_details.foreign_noneu_only,
                               rule_details.child_char255_9,
                               rule_details.child_char4000_3,
                               rule_details.child_char4000_4,
                               rule_details.child_char4000_5,
                               rule_details.child_num_1,
                               rule_details.rule_listed,
                               rule_details.rule_unlisted,
                               rule_details.rule_literature,
                               rule_details.child_num_24,
                               rule_details.child_num_4,
                               rule_details.rule_initial,
                               rule_details.rule_fu,
                               rule_details.child_num_7,
                               rule_details.child_num_8,
                               rule_details.child_num_10,
                               rule_details.rule_fatal,
                               rule_details.rule_lifethreatening,
                               rule_details.rule_serious,
                               rule_details.rule_nonserious,
                               rule_details.rule_preserve_lic,
                               rule_details.rule_report_formats,
                               rule_details.rule_territory_id,
                               rule_details.rule_territory_iso2,
                               obligation.duedate,
                               obligation.scheduletargetdestination_id,
                               obligation.notes,
                               obligation.license,
                               obligation.license_id,
                               obligation.incident_region_id,
                               obligation.event_fatal,
                               obligation.event_lifethreatening,
                               obligation.event_hospitalization,
                               obligation.event_disabling,
                               obligation.event_congenital,
                               obligation.event_other_serious,
                               obligation.event,
                               obligation.product,
                               obligation.unblind,
                               obligation.showpiidata,
                               obligation.event_id,
                               obligation.product_rec_id,
                               obligation.event_meddrallt,
                               obligation.incident_id,
                               obligation.incident_revision,
                               obligation.fullfil_exp_criteria,
                               obligation.event_llt_code,
                               obligation.c_1_1,
                               obligation.event_territory_id,
                               obligation.icsr_nullify_amend,
                               obligation.icsr_study_type,
                               obligation.icsr_original_sender,
                               obligation.susprod_type,
                               obligation.icsr_receipt_date,
                               obligation.incident_sender_dest_id,
                               obligation.med_confirmed,
                               obligation.license_auth_number,
                               obligation.product_master_id,
                               l_debug || 'INFO: GOM_SCHEDULE_SUBMISSION_RECORDS: Mismatch: Case is not medically confirmed' );
                    --
                    continue; -- Only if med. confirmed. 
                end if; 
                -- Literature 
                if
                    l_lit_count > 0
                    and rule_details.rule_literature = 0
                then 
                    --
                    insert into gom_schedule_submission_records_log (
                        instance_id,
                        master_id,
                        revision,
                        rule_master_type,
                        master_orgentity_dest_id,
                        rule_master_type_id,
                        rule_id,
                        rule_title,
                        master_orgentity_id,
                        master_study_id,
                        rule_non_valid,
                        rule_non_valid_tag,
                        rule_lack_of_effect,
                        rule_lack_of_effect_smq,
                        rule_no_return_to_reg,
                        rule_med_confirmed,
                        rule_drug_not_adm,
                        rule_causality,
                        child_char255_18,
                        rule_smq,
                        rule_smq_type,
                        child_char255_35,
                        filterontag,
                        excludeontag,
                        foreign_eu_only,
                        foreign_noneu_only,
                        child_char255_9,
                        child_char4000_3,
                        child_char4000_4,
                        child_char4000_5,
                        child_num_1,
                        rule_listed,
                        rule_unlisted,
                        rule_literature,
                        child_num_24,
                        child_num_4,
                        rule_initial,
                        rule_fu,
                        child_num_7,
                        child_num_8,
                        child_num_10,
                        rule_fatal,
                        rule_lifethreatening,
                        rule_serious,
                        rule_nonserious,
                        rule_preserve_lic,
                        rule_report_formats,
                        rule_territory_id,
                        rule_territory_iso2,
                        duedate,
                        scheduletargetdestination_id,
                        notes,
                        license,
                        license_id,
                        incident_region_id,
                        event_fatal,
                        event_lifethreatening,
                        event_hospitalization,
                        event_disabling,
                        event_congenital,
                        event_other_serious,
                        event,
                        product,
                        unblind,
                        showpiidata,
                        event_id,
                        product_rec_id,
                        event_meddrallt,
                        incident_id,
                        incident_revision,
                        fullfil_exp_criteria,
                        event_llt_code,
                        c_1_1,
                        event_territory_id,
                        icsr_nullify_amend,
                        icsr_study_type,
                        icsr_original_sender,
                        susprod_type,
                        icsr_receipt_date,
                        incident_sender_dest_id,
                        med_confirmed,
                        license_auth_number,
                        product_master_id,
                        log_comment
                    ) values ( p_instance_id,
                               l_master_id,
                               l_revision,
                               rule_details.rule_master_type,
                               rule_details.master_orgentity_dest_id,
                               rule_details.rule_master_type_id,
                               rule_details.rule_id,
                               rule_details.rule_title,
                               rule_details.master_orgentity_id,
                               rule_details.master_study_id,
                               rule_details.rule_non_valid,
                               rule_details.rule_non_valid_tag,
                               rule_details.rule_lack_of_effect,
                               rule_details.rule_lack_of_effect_smq,
                               rule_details.rule_no_return_to_reg,
                               rule_details.rule_med_confirmed,
                               rule_details.rule_drug_not_adm,
                               rule_details.rule_causality,
                               rule_details.child_char255_18,
                               rule_details.rule_smq,
                               rule_details.rule_smq_type,
                               rule_details.child_char255_35,
                               rule_details.filterontag,
                               rule_details.excludeontag,
                               rule_details.foreign_eu_only,
                               rule_details.foreign_noneu_only,
                               rule_details.child_char255_9,
                               rule_details.child_char4000_3,
                               rule_details.child_char4000_4,
                               rule_details.child_char4000_5,
                               rule_details.child_num_1,
                               rule_details.rule_listed,
                               rule_details.rule_unlisted,
                               rule_details.rule_literature,
                               rule_details.child_num_24,
                               rule_details.child_num_4,
                               rule_details.rule_initial,
                               rule_details.rule_fu,
                               rule_details.child_num_7,
                               rule_details.child_num_8,
                               rule_details.child_num_10,
                               rule_details.rule_fatal,
                               rule_details.rule_lifethreatening,
                               rule_details.rule_serious,
                               rule_details.rule_nonserious,
                               rule_details.rule_preserve_lic,
                               rule_details.rule_report_formats,
                               rule_details.rule_territory_id,
                               rule_details.rule_territory_iso2,
                               obligation.duedate,
                               obligation.scheduletargetdestination_id,
                               obligation.notes,
                               obligation.license,
                               obligation.license_id,
                               obligation.incident_region_id,
                               obligation.event_fatal,
                               obligation.event_lifethreatening,
                               obligation.event_hospitalization,
                               obligation.event_disabling,
                               obligation.event_congenital,
                               obligation.event_other_serious,
                               obligation.event,
                               obligation.product,
                               obligation.unblind,
                               obligation.showpiidata,
                               obligation.event_id,
                               obligation.product_rec_id,
                               obligation.event_meddrallt,
                               obligation.incident_id,
                               obligation.incident_revision,
                               obligation.fullfil_exp_criteria,
                               obligation.event_llt_code,
                               obligation.c_1_1,
                               obligation.event_territory_id,
                               obligation.icsr_nullify_amend,
                               obligation.icsr_study_type,
                               obligation.icsr_original_sender,
                               obligation.susprod_type,
                               obligation.icsr_receipt_date,
                               obligation.incident_sender_dest_id,
                               obligation.med_confirmed,
                               obligation.license_auth_number,
                               obligation.product_master_id,
                               l_debug || 'INFO: GOM_SCHEDULE_SUBMISSION_RECORDS: Mismatch: Literature cases excluded' );
                    --
                    continue; -- Exclude lit. 
                elsif
                    l_lit_count = 0
                    and rule_details.rule_literature = 3
                then 
                    --
                    insert into gom_schedule_submission_records_log (
                        instance_id,
                        master_id,
                        revision,
                        rule_master_type,
                        master_orgentity_dest_id,
                        rule_master_type_id,
                        rule_id,
                        rule_title,
                        master_orgentity_id,
                        master_study_id,
                        rule_non_valid,
                        rule_non_valid_tag,
                        rule_lack_of_effect,
                        rule_lack_of_effect_smq,
                        rule_no_return_to_reg,
                        rule_med_confirmed,
                        rule_drug_not_adm,
                        rule_causality,
                        child_char255_18,
                        rule_smq,
                        rule_smq_type,
                        child_char255_35,
                        filterontag,
                        excludeontag,
                        foreign_eu_only,
                        foreign_noneu_only,
                        child_char255_9,
                        child_char4000_3,
                        child_char4000_4,
                        child_char4000_5,
                        child_num_1,
                        rule_listed,
                        rule_unlisted,
                        rule_literature,
                        child_num_24,
                        child_num_4,
                        rule_initial,
                        rule_fu,
                        child_num_7,
                        child_num_8,
                        child_num_10,
                        rule_fatal,
                        rule_lifethreatening,
                        rule_serious,
                        rule_nonserious,
                        rule_preserve_lic,
                        rule_report_formats,
                        rule_territory_id,
                        rule_territory_iso2,
                        duedate,
                        scheduletargetdestination_id,
                        notes,
                        license,
                        license_id,
                        incident_region_id,
                        event_fatal,
                        event_lifethreatening,
                        event_hospitalization,
                        event_disabling,
                        event_congenital,
                        event_other_serious,
                        event,
                        product,
                        unblind,
                        showpiidata,
                        event_id,
                        product_rec_id,
                        event_meddrallt,
                        incident_id,
                        incident_revision,
                        fullfil_exp_criteria,
                        event_llt_code,
                        c_1_1,
                        event_territory_id,
                        icsr_nullify_amend,
                        icsr_study_type,
                        icsr_original_sender,
                        susprod_type,
                        icsr_receipt_date,
                        incident_sender_dest_id,
                        med_confirmed,
                        license_auth_number,
                        product_master_id,
                        log_comment
                    ) values ( p_instance_id,
                               l_master_id,
                               l_revision,
                               rule_details.rule_master_type,
                               rule_details.master_orgentity_dest_id,
                               rule_details.rule_master_type_id,
                               rule_details.rule_id,
                               rule_details.rule_title,
                               rule_details.master_orgentity_id,
                               rule_details.master_study_id,
                               rule_details.rule_non_valid,
                               rule_details.rule_non_valid_tag,
                               rule_details.rule_lack_of_effect,
                               rule_details.rule_lack_of_effect_smq,
                               rule_details.rule_no_return_to_reg,
                               rule_details.rule_med_confirmed,
                               rule_details.rule_drug_not_adm,
                               rule_details.rule_causality,
                               rule_details.child_char255_18,
                               rule_details.rule_smq,
                               rule_details.rule_smq_type,
                               rule_details.child_char255_35,
                               rule_details.filterontag,
                               rule_details.excludeontag,
                               rule_details.foreign_eu_only,
                               rule_details.foreign_noneu_only,
                               rule_details.child_char255_9,
                               rule_details.child_char4000_3,
                               rule_details.child_char4000_4,
                               rule_details.child_char4000_5,
                               rule_details.child_num_1,
                               rule_details.rule_listed,
                               rule_details.rule_unlisted,
                               rule_details.rule_literature,
                               rule_details.child_num_24,
                               rule_details.child_num_4,
                               rule_details.rule_initial,
                               rule_details.rule_fu,
                               rule_details.child_num_7,
                               rule_details.child_num_8,
                               rule_details.child_num_10,
                               rule_details.rule_fatal,
                               rule_details.rule_lifethreatening,
                               rule_details.rule_serious,
                               rule_details.rule_nonserious,
                               rule_details.rule_preserve_lic,
                               rule_details.rule_report_formats,
                               rule_details.rule_territory_id,
                               rule_details.rule_territory_iso2,
                               obligation.duedate,
                               obligation.scheduletargetdestination_id,
                               obligation.notes,
                               obligation.license,
                               obligation.license_id,
                               obligation.incident_region_id,
                               obligation.event_fatal,
                               obligation.event_lifethreatening,
                               obligation.event_hospitalization,
                               obligation.event_disabling,
                               obligation.event_congenital,
                               obligation.event_other_serious,
                               obligation.event,
                               obligation.product,
                               obligation.unblind,
                               obligation.showpiidata,
                               obligation.event_id,
                               obligation.product_rec_id,
                               obligation.event_meddrallt,
                               obligation.incident_id,
                               obligation.incident_revision,
                               obligation.fullfil_exp_criteria,
                               obligation.event_llt_code,
                               obligation.c_1_1,
                               obligation.event_territory_id,
                               obligation.icsr_nullify_amend,
                               obligation.icsr_study_type,
                               obligation.icsr_original_sender,
                               obligation.susprod_type,
                               obligation.icsr_receipt_date,
                               obligation.incident_sender_dest_id,
                               obligation.med_confirmed,
                               obligation.license_auth_number,
                               obligation.product_master_id,
                               l_debug || 'INFO: GOM_SCHEDULE_SUBMISSION_RECORDS: Mismatch: Only literature cases' );
                    --
                    continue; -- Only lit. 
                elsif
                    l_lit_count > 0
                    and rule_details.rule_literature = 2
                then
                    l_supercriteria := 1; -- Include irrespectively of other criteria  
                end if; 
                -- Non-valid cases 
                l_tagmatchcount := 0;
                if rule_details.rule_non_valid_tag is not null then
                    select
                        count(1)
                    into l_tagmatchcount
                    from
                        gom_process_master_x_keywords
                    where
                            master_id = obligation.incident_id
                        and keyword = rule_details.rule_non_valid_tag; -- Not revisioned - no join on revision          
                end if;

                if
                    l_tagmatchcount > 0
                    and rule_details.rule_non_valid = 0
                then 
                    --
                    insert into gom_schedule_submission_records_log (
                        instance_id,
                        master_id,
                        revision,
                        rule_master_type,
                        master_orgentity_dest_id,
                        rule_master_type_id,
                        rule_id,
                        rule_title,
                        master_orgentity_id,
                        master_study_id,
                        rule_non_valid,
                        rule_non_valid_tag,
                        rule_lack_of_effect,
                        rule_lack_of_effect_smq,
                        rule_no_return_to_reg,
                        rule_med_confirmed,
                        rule_drug_not_adm,
                        rule_causality,
                        child_char255_18,
                        rule_smq,
                        rule_smq_type,
                        child_char255_35,
                        filterontag,
                        excludeontag,
                        foreign_eu_only,
                        foreign_noneu_only,
                        child_char255_9,
                        child_char4000_3,
                        child_char4000_4,
                        child_char4000_5,
                        child_num_1,
                        rule_listed,
                        rule_unlisted,
                        rule_literature,
                        child_num_24,
                        child_num_4,
                        rule_initial,
                        rule_fu,
                        child_num_7,
                        child_num_8,
                        child_num_10,
                        rule_fatal,
                        rule_lifethreatening,
                        rule_serious,
                        rule_nonserious,
                        rule_preserve_lic,
                        rule_report_formats,
                        rule_territory_id,
                        rule_territory_iso2,
                        duedate,
                        scheduletargetdestination_id,
                        notes,
                        license,
                        license_id,
                        incident_region_id,
                        event_fatal,
                        event_lifethreatening,
                        event_hospitalization,
                        event_disabling,
                        event_congenital,
                        event_other_serious,
                        event,
                        product,
                        unblind,
                        showpiidata,
                        event_id,
                        product_rec_id,
                        event_meddrallt,
                        incident_id,
                        incident_revision,
                        fullfil_exp_criteria,
                        event_llt_code,
                        c_1_1,
                        event_territory_id,
                        icsr_nullify_amend,
                        icsr_study_type,
                        icsr_original_sender,
                        susprod_type,
                        icsr_receipt_date,
                        incident_sender_dest_id,
                        med_confirmed,
                        license_auth_number,
                        product_master_id,
                        log_comment
                    ) values ( p_instance_id,
                               l_master_id,
                               l_revision,
                               rule_details.rule_master_type,
                               rule_details.master_orgentity_dest_id,
                               rule_details.rule_master_type_id,
                               rule_details.rule_id,
                               rule_details.rule_title,
                               rule_details.master_orgentity_id,
                               rule_details.master_study_id,
                               rule_details.rule_non_valid,
                               rule_details.rule_non_valid_tag,
                               rule_details.rule_lack_of_effect,
                               rule_details.rule_lack_of_effect_smq,
                               rule_details.rule_no_return_to_reg,
                               rule_details.rule_med_confirmed,
                               rule_details.rule_drug_not_adm,
                               rule_details.rule_causality,
                               rule_details.child_char255_18,
                               rule_details.rule_smq,
                               rule_details.rule_smq_type,
                               rule_details.child_char255_35,
                               rule_details.filterontag,
                               rule_details.excludeontag,
                               rule_details.foreign_eu_only,
                               rule_details.foreign_noneu_only,
                               rule_details.child_char255_9,
                               rule_details.child_char4000_3,
                               rule_details.child_char4000_4,
                               rule_details.child_char4000_5,
                               rule_details.child_num_1,
                               rule_details.rule_listed,
                               rule_details.rule_unlisted,
                               rule_details.rule_literature,
                               rule_details.child_num_24,
                               rule_details.child_num_4,
                               rule_details.rule_initial,
                               rule_details.rule_fu,
                               rule_details.child_num_7,
                               rule_details.child_num_8,
                               rule_details.child_num_10,
                               rule_details.rule_fatal,
                               rule_details.rule_lifethreatening,
                               rule_details.rule_serious,
                               rule_details.rule_nonserious,
                               rule_details.rule_preserve_lic,
                               rule_details.rule_report_formats,
                               rule_details.rule_territory_id,
                               rule_details.rule_territory_iso2,
                               obligation.duedate,
                               obligation.scheduletargetdestination_id,
                               obligation.notes,
                               obligation.license,
                               obligation.license_id,
                               obligation.incident_region_id,
                               obligation.event_fatal,
                               obligation.event_lifethreatening,
                               obligation.event_hospitalization,
                               obligation.event_disabling,
                               obligation.event_congenital,
                               obligation.event_other_serious,
                               obligation.event,
                               obligation.product,
                               obligation.unblind,
                               obligation.showpiidata,
                               obligation.event_id,
                               obligation.product_rec_id,
                               obligation.event_meddrallt,
                               obligation.incident_id,
                               obligation.incident_revision,
                               obligation.fullfil_exp_criteria,
                               obligation.event_llt_code,
                               obligation.c_1_1,
                               obligation.event_territory_id,
                               obligation.icsr_nullify_amend,
                               obligation.icsr_study_type,
                               obligation.icsr_original_sender,
                               obligation.susprod_type,
                               obligation.icsr_receipt_date,
                               obligation.incident_sender_dest_id,
                               obligation.med_confirmed,
                               obligation.license_auth_number,
                               obligation.product_master_id,
                               l_debug || 'INFO: GOM_SCHEDULE_SUBMISSION_RECORDS: Mismatch: Non-valid cases excluded' );
                    --
                    continue; -- Exclude nonvalid. 
                elsif
                    l_tagmatchcount = 0
                    and rule_details.rule_non_valid = 3
                then 
                    --
                    insert into gom_schedule_submission_records_log (
                        instance_id,
                        master_id,
                        revision,
                        rule_master_type,
                        master_orgentity_dest_id,
                        rule_master_type_id,
                        rule_id,
                        rule_title,
                        master_orgentity_id,
                        master_study_id,
                        rule_non_valid,
                        rule_non_valid_tag,
                        rule_lack_of_effect,
                        rule_lack_of_effect_smq,
                        rule_no_return_to_reg,
                        rule_med_confirmed,
                        rule_drug_not_adm,
                        rule_causality,
                        child_char255_18,
                        rule_smq,
                        rule_smq_type,
                        child_char255_35,
                        filterontag,
                        excludeontag,
                        foreign_eu_only,
                        foreign_noneu_only,
                        child_char255_9,
                        child_char4000_3,
                        child_char4000_4,
                        child_char4000_5,
                        child_num_1,
                        rule_listed,
                        rule_unlisted,
                        rule_literature,
                        child_num_24,
                        child_num_4,
                        rule_initial,
                        rule_fu,
                        child_num_7,
                        child_num_8,
                        child_num_10,
                        rule_fatal,
                        rule_lifethreatening,
                        rule_serious,
                        rule_nonserious,
                        rule_preserve_lic,
                        rule_report_formats,
                        rule_territory_id,
                        rule_territory_iso2,
                        duedate,
                        scheduletargetdestination_id,
                        notes,
                        license,
                        license_id,
                        incident_region_id,
                        event_fatal,
                        event_lifethreatening,
                        event_hospitalization,
                        event_disabling,
                        event_congenital,
                        event_other_serious,
                        event,
                        product,
                        unblind,
                        showpiidata,
                        event_id,
                        product_rec_id,
                        event_meddrallt,
                        incident_id,
                        incident_revision,
                        fullfil_exp_criteria,
                        event_llt_code,
                        c_1_1,
                        event_territory_id,
                        icsr_nullify_amend,
                        icsr_study_type,
                        icsr_original_sender,
                        susprod_type,
                        icsr_receipt_date,
                        incident_sender_dest_id,
                        med_confirmed,
                        license_auth_number,
                        product_master_id,
                        log_comment
                    ) values ( p_instance_id,
                               l_master_id,
                               l_revision,
                               rule_details.rule_master_type,
                               rule_details.master_orgentity_dest_id,
                               rule_details.rule_master_type_id,
                               rule_details.rule_id,
                               rule_details.rule_title,
                               rule_details.master_orgentity_id,
                               rule_details.master_study_id,
                               rule_details.rule_non_valid,
                               rule_details.rule_non_valid_tag,
                               rule_details.rule_lack_of_effect,
                               rule_details.rule_lack_of_effect_smq,
                               rule_details.rule_no_return_to_reg,
                               rule_details.rule_med_confirmed,
                               rule_details.rule_drug_not_adm,
                               rule_details.rule_causality,
                               rule_details.child_char255_18,
                               rule_details.rule_smq,
                               rule_details.rule_smq_type,
                               rule_details.child_char255_35,
                               rule_details.filterontag,
                               rule_details.excludeontag,
                               rule_details.foreign_eu_only,
                               rule_details.foreign_noneu_only,
                               rule_details.child_char255_9,
                               rule_details.child_char4000_3,
                               rule_details.child_char4000_4,
                               rule_details.child_char4000_5,
                               rule_details.child_num_1,
                               rule_details.rule_listed,
                               rule_details.rule_unlisted,
                               rule_details.rule_literature,
                               rule_details.child_num_24,
                               rule_details.child_num_4,
                               rule_details.rule_initial,
                               rule_details.rule_fu,
                               rule_details.child_num_7,
                               rule_details.child_num_8,
                               rule_details.child_num_10,
                               rule_details.rule_fatal,
                               rule_details.rule_lifethreatening,
                               rule_details.rule_serious,
                               rule_details.rule_nonserious,
                               rule_details.rule_preserve_lic,
                               rule_details.rule_report_formats,
                               rule_details.rule_territory_id,
                               rule_details.rule_territory_iso2,
                               obligation.duedate,
                               obligation.scheduletargetdestination_id,
                               obligation.notes,
                               obligation.license,
                               obligation.license_id,
                               obligation.incident_region_id,
                               obligation.event_fatal,
                               obligation.event_lifethreatening,
                               obligation.event_hospitalization,
                               obligation.event_disabling,
                               obligation.event_congenital,
                               obligation.event_other_serious,
                               obligation.event,
                               obligation.product,
                               obligation.unblind,
                               obligation.showpiidata,
                               obligation.event_id,
                               obligation.product_rec_id,
                               obligation.event_meddrallt,
                               obligation.incident_id,
                               obligation.incident_revision,
                               obligation.fullfil_exp_criteria,
                               obligation.event_llt_code,
                               obligation.c_1_1,
                               obligation.event_territory_id,
                               obligation.icsr_nullify_amend,
                               obligation.icsr_study_type,
                               obligation.icsr_original_sender,
                               obligation.susprod_type,
                               obligation.icsr_receipt_date,
                               obligation.incident_sender_dest_id,
                               obligation.med_confirmed,
                               obligation.license_auth_number,
                               obligation.product_master_id,
                               l_debug || 'INFO: GOM_SCHEDULE_SUBMISSION_RECORDS: Mismatch: Only non-valid cases' );
                    --
                    continue; -- Only nonvalid. 
                elsif
                    l_tagmatchcount > 0
                    and rule_details.rule_non_valid = 2
                then
                    l_supercriteria := 1; -- Include irrespectively of other criteria  
                end if; 
                -- Lack of efficacy
                if rule_details.rule_lack_of_effect_smq is not null then
                    select
                        count(1)
                    into l_temp
                    from
                             meddra_low_level_term llt
                        join meddra_x_collection c on llt.pt_code = c.meddra_pt_code
                        join gom_process_master  m on m.master_id = c.collection_id
                                                     and m.revision = c.collection_revision
                    where
                            llt.llt_code = obligation.event_llt_code
                        and c.collection_id = rule_details.rule_lack_of_effect_smq
                        and m.current_revision = 1;

                    if
                        l_temp > 0
                        and rule_details.rule_lack_of_effect = 0
                    then 
                        --
                        insert into gom_schedule_submission_records_log (
                            instance_id,
                            master_id,
                            revision,
                            rule_master_type,
                            master_orgentity_dest_id,
                            rule_master_type_id,
                            rule_id,
                            rule_title,
                            master_orgentity_id,
                            master_study_id,
                            rule_non_valid,
                            rule_non_valid_tag,
                            rule_lack_of_effect,
                            rule_lack_of_effect_smq,
                            rule_no_return_to_reg,
                            rule_med_confirmed,
                            rule_drug_not_adm,
                            rule_causality,
                            child_char255_18,
                            rule_smq,
                            rule_smq_type,
                            child_char255_35,
                            filterontag,
                            excludeontag,
                            foreign_eu_only,
                            foreign_noneu_only,
                            child_char255_9,
                            child_char4000_3,
                            child_char4000_4,
                            child_char4000_5,
                            child_num_1,
                            rule_listed,
                            rule_unlisted,
                            rule_literature,
                            child_num_24,
                            child_num_4,
                            rule_initial,
                            rule_fu,
                            child_num_7,
                            child_num_8,
                            child_num_10,
                            rule_fatal,
                            rule_lifethreatening,
                            rule_serious,
                            rule_nonserious,
                            rule_preserve_lic,
                            rule_report_formats,
                            rule_territory_id,
                            rule_territory_iso2,
                            duedate,
                            scheduletargetdestination_id,
                            notes,
                            license,
                            license_id,
                            incident_region_id,
                            event_fatal,
                            event_lifethreatening,
                            event_hospitalization,
                            event_disabling,
                            event_congenital,
                            event_other_serious,
                            event,
                            product,
                            unblind,
                            showpiidata,
                            event_id,
                            product_rec_id,
                            event_meddrallt,
                            incident_id,
                            incident_revision,
                            fullfil_exp_criteria,
                            event_llt_code,
                            c_1_1,
                            event_territory_id,
                            icsr_nullify_amend,
                            icsr_study_type,
                            icsr_original_sender,
                            susprod_type,
                            icsr_receipt_date,
                            incident_sender_dest_id,
                            med_confirmed,
                            license_auth_number,
                            product_master_id,
                            log_comment
                        ) values ( p_instance_id,
                                   l_master_id,
                                   l_revision,
                                   rule_details.rule_master_type,
                                   rule_details.master_orgentity_dest_id,
                                   rule_details.rule_master_type_id,
                                   rule_details.rule_id,
                                   rule_details.rule_title,
                                   rule_details.master_orgentity_id,
                                   rule_details.master_study_id,
                                   rule_details.rule_non_valid,
                                   rule_details.rule_non_valid_tag,
                                   rule_details.rule_lack_of_effect,
                                   rule_details.rule_lack_of_effect_smq,
                                   rule_details.rule_no_return_to_reg,
                                   rule_details.rule_med_confirmed,
                                   rule_details.rule_drug_not_adm,
                                   rule_details.rule_causality,
                                   rule_details.child_char255_18,
                                   rule_details.rule_smq,
                                   rule_details.rule_smq_type,
                                   rule_details.child_char255_35,
                                   rule_details.filterontag,
                                   rule_details.excludeontag,
                                   rule_details.foreign_eu_only,
                                   rule_details.foreign_noneu_only,
                                   rule_details.child_char255_9,
                                   rule_details.child_char4000_3,
                                   rule_details.child_char4000_4,
                                   rule_details.child_char4000_5,
                                   rule_details.child_num_1,
                                   rule_details.rule_listed,
                                   rule_details.rule_unlisted,
                                   rule_details.rule_literature,
                                   rule_details.child_num_24,
                                   rule_details.child_num_4,
                                   rule_details.rule_initial,
                                   rule_details.rule_fu,
                                   rule_details.child_num_7,
                                   rule_details.child_num_8,
                                   rule_details.child_num_10,
                                   rule_details.rule_fatal,
                                   rule_details.rule_lifethreatening,
                                   rule_details.rule_serious,
                                   rule_details.rule_nonserious,
                                   rule_details.rule_preserve_lic,
                                   rule_details.rule_report_formats,
                                   rule_details.rule_territory_id,
                                   rule_details.rule_territory_iso2,
                                   obligation.duedate,
                                   obligation.scheduletargetdestination_id,
                                   obligation.notes,
                                   obligation.license,
                                   obligation.license_id,
                                   obligation.incident_region_id,
                                   obligation.event_fatal,
                                   obligation.event_lifethreatening,
                                   obligation.event_hospitalization,
                                   obligation.event_disabling,
                                   obligation.event_congenital,
                                   obligation.event_other_serious,
                                   obligation.event,
                                   obligation.product,
                                   obligation.unblind,
                                   obligation.showpiidata,
                                   obligation.event_id,
                                   obligation.product_rec_id,
                                   obligation.event_meddrallt,
                                   obligation.incident_id,
                                   obligation.incident_revision,
                                   obligation.fullfil_exp_criteria,
                                   obligation.event_llt_code,
                                   obligation.c_1_1,
                                   obligation.event_territory_id,
                                   obligation.icsr_nullify_amend,
                                   obligation.icsr_study_type,
                                   obligation.icsr_original_sender,
                                   obligation.susprod_type,
                                   obligation.icsr_receipt_date,
                                   obligation.incident_sender_dest_id,
                                   obligation.med_confirmed,
                                   obligation.license_auth_number,
                                   obligation.product_master_id,
                                   l_debug || 'INFO: GOM_SCHEDULE_SUBMISSION_RECORDS: Mismatch: Lack of effect cases excluded' );
                        --
                        continue; -- Exclude 
                    elsif
                        l_temp = 0
                        and rule_details.rule_lack_of_effect = 3
                    then 
                        --
                        insert into gom_schedule_submission_records_log (
                            instance_id,
                            master_id,
                            revision,
                            rule_master_type,
                            master_orgentity_dest_id,
                            rule_master_type_id,
                            rule_id,
                            rule_title,
                            master_orgentity_id,
                            master_study_id,
                            rule_non_valid,
                            rule_non_valid_tag,
                            rule_lack_of_effect,
                            rule_lack_of_effect_smq,
                            rule_no_return_to_reg,
                            rule_med_confirmed,
                            rule_drug_not_adm,
                            rule_causality,
                            child_char255_18,
                            rule_smq,
                            rule_smq_type,
                            child_char255_35,
                            filterontag,
                            excludeontag,
                            foreign_eu_only,
                            foreign_noneu_only,
                            child_char255_9,
                            child_char4000_3,
                            child_char4000_4,
                            child_char4000_5,
                            child_num_1,
                            rule_listed,
                            rule_unlisted,
                            rule_literature,
                            child_num_24,
                            child_num_4,
                            rule_initial,
                            rule_fu,
                            child_num_7,
                            child_num_8,
                            child_num_10,
                            rule_fatal,
                            rule_lifethreatening,
                            rule_serious,
                            rule_nonserious,
                            rule_preserve_lic,
                            rule_report_formats,
                            rule_territory_id,
                            rule_territory_iso2,
                            duedate,
                            scheduletargetdestination_id,
                            notes,
                            license,
                            license_id,
                            incident_region_id,
                            event_fatal,
                            event_lifethreatening,
                            event_hospitalization,
                            event_disabling,
                            event_congenital,
                            event_other_serious,
                            event,
                            product,
                            unblind,
                            showpiidata,
                            event_id,
                            product_rec_id,
                            event_meddrallt,
                            incident_id,
                            incident_revision,
                            fullfil_exp_criteria,
                            event_llt_code,
                            c_1_1,
                            event_territory_id,
                            icsr_nullify_amend,
                            icsr_study_type,
                            icsr_original_sender,
                            susprod_type,
                            icsr_receipt_date,
                            incident_sender_dest_id,
                            med_confirmed,
                            license_auth_number,
                            product_master_id,
                            log_comment
                        ) values ( p_instance_id,
                                   l_master_id,
                                   l_revision,
                                   rule_details.rule_master_type,
                                   rule_details.master_orgentity_dest_id,
                                   rule_details.rule_master_type_id,
                                   rule_details.rule_id,
                                   rule_details.rule_title,
                                   rule_details.master_orgentity_id,
                                   rule_details.master_study_id,
                                   rule_details.rule_non_valid,
                                   rule_details.rule_non_valid_tag,
                                   rule_details.rule_lack_of_effect,
                                   rule_details.rule_lack_of_effect_smq,
                                   rule_details.rule_no_return_to_reg,
                                   rule_details.rule_med_confirmed,
                                   rule_details.rule_drug_not_adm,
                                   rule_details.rule_causality,
                                   rule_details.child_char255_18,
                                   rule_details.rule_smq,
                                   rule_details.rule_smq_type,
                                   rule_details.child_char255_35,
                                   rule_details.filterontag,
                                   rule_details.excludeontag,
                                   rule_details.foreign_eu_only,
                                   rule_details.foreign_noneu_only,
                                   rule_details.child_char255_9,
                                   rule_details.child_char4000_3,
                                   rule_details.child_char4000_4,
                                   rule_details.child_char4000_5,
                                   rule_details.child_num_1,
                                   rule_details.rule_listed,
                                   rule_details.rule_unlisted,
                                   rule_details.rule_literature,
                                   rule_details.child_num_24,
                                   rule_details.child_num_4,
                                   rule_details.rule_initial,
                                   rule_details.rule_fu,
                                   rule_details.child_num_7,
                                   rule_details.child_num_8,
                                   rule_details.child_num_10,
                                   rule_details.rule_fatal,
                                   rule_details.rule_lifethreatening,
                                   rule_details.rule_serious,
                                   rule_details.rule_nonserious,
                                   rule_details.rule_preserve_lic,
                                   rule_details.rule_report_formats,
                                   rule_details.rule_territory_id,
                                   rule_details.rule_territory_iso2,
                                   obligation.duedate,
                                   obligation.scheduletargetdestination_id,
                                   obligation.notes,
                                   obligation.license,
                                   obligation.license_id,
                                   obligation.incident_region_id,
                                   obligation.event_fatal,
                                   obligation.event_lifethreatening,
                                   obligation.event_hospitalization,
                                   obligation.event_disabling,
                                   obligation.event_congenital,
                                   obligation.event_other_serious,
                                   obligation.event,
                                   obligation.product,
                                   obligation.unblind,
                                   obligation.showpiidata,
                                   obligation.event_id,
                                   obligation.product_rec_id,
                                   obligation.event_meddrallt,
                                   obligation.incident_id,
                                   obligation.incident_revision,
                                   obligation.fullfil_exp_criteria,
                                   obligation.event_llt_code,
                                   obligation.c_1_1,
                                   obligation.event_territory_id,
                                   obligation.icsr_nullify_amend,
                                   obligation.icsr_study_type,
                                   obligation.icsr_original_sender,
                                   obligation.susprod_type,
                                   obligation.icsr_receipt_date,
                                   obligation.incident_sender_dest_id,
                                   obligation.med_confirmed,
                                   obligation.license_auth_number,
                                   obligation.product_master_id,
                                   l_debug || 'INFO: GOM_SCHEDULE_SUBMISSION_RECORDS: Mismatch: Only lack of effect cases' );
                        --
                        continue; -- Only 
                    elsif
                        l_temp > 0
                        and rule_details.rule_lack_of_effect = 2
                    then
                        l_supercriteria := 1; -- Include irrespectively of other criteria  
                    end if;

                end if;   
                -- Drug type 
                if
                    rule_details.rule_drug_not_adm = 0
                    and obligation.susprod_type = 4
                then 
                    --
                    insert into gom_schedule_submission_records_log (
                        instance_id,
                        master_id,
                        revision,
                        rule_master_type,
                        master_orgentity_dest_id,
                        rule_master_type_id,
                        rule_id,
                        rule_title,
                        master_orgentity_id,
                        master_study_id,
                        rule_non_valid,
                        rule_non_valid_tag,
                        rule_lack_of_effect,
                        rule_lack_of_effect_smq,
                        rule_no_return_to_reg,
                        rule_med_confirmed,
                        rule_drug_not_adm,
                        rule_causality,
                        child_char255_18,
                        rule_smq,
                        rule_smq_type,
                        child_char255_35,
                        filterontag,
                        excludeontag,
                        foreign_eu_only,
                        foreign_noneu_only,
                        child_char255_9,
                        child_char4000_3,
                        child_char4000_4,
                        child_char4000_5,
                        child_num_1,
                        rule_listed,
                        rule_unlisted,
                        rule_literature,
                        child_num_24,
                        child_num_4,
                        rule_initial,
                        rule_fu,
                        child_num_7,
                        child_num_8,
                        child_num_10,
                        rule_fatal,
                        rule_lifethreatening,
                        rule_serious,
                        rule_nonserious,
                        rule_preserve_lic,
                        rule_report_formats,
                        rule_territory_id,
                        rule_territory_iso2,
                        duedate,
                        scheduletargetdestination_id,
                        notes,
                        license,
                        license_id,
                        incident_region_id,
                        event_fatal,
                        event_lifethreatening,
                        event_hospitalization,
                        event_disabling,
                        event_congenital,
                        event_other_serious,
                        event,
                        product,
                        unblind,
                        showpiidata,
                        event_id,
                        product_rec_id,
                        event_meddrallt,
                        incident_id,
                        incident_revision,
                        fullfil_exp_criteria,
                        event_llt_code,
                        c_1_1,
                        event_territory_id,
                        icsr_nullify_amend,
                        icsr_study_type,
                        icsr_original_sender,
                        susprod_type,
                        icsr_receipt_date,
                        incident_sender_dest_id,
                        med_confirmed,
                        license_auth_number,
                        product_master_id,
                        log_comment
                    ) values ( p_instance_id,
                               l_master_id,
                               l_revision,
                               rule_details.rule_master_type,
                               rule_details.master_orgentity_dest_id,
                               rule_details.rule_master_type_id,
                               rule_details.rule_id,
                               rule_details.rule_title,
                               rule_details.master_orgentity_id,
                               rule_details.master_study_id,
                               rule_details.rule_non_valid,
                               rule_details.rule_non_valid_tag,
                               rule_details.rule_lack_of_effect,
                               rule_details.rule_lack_of_effect_smq,
                               rule_details.rule_no_return_to_reg,
                               rule_details.rule_med_confirmed,
                               rule_details.rule_drug_not_adm,
                               rule_details.rule_causality,
                               rule_details.child_char255_18,
                               rule_details.rule_smq,
                               rule_details.rule_smq_type,
                               rule_details.child_char255_35,
                               rule_details.filterontag,
                               rule_details.excludeontag,
                               rule_details.foreign_eu_only,
                               rule_details.foreign_noneu_only,
                               rule_details.child_char255_9,
                               rule_details.child_char4000_3,
                               rule_details.child_char4000_4,
                               rule_details.child_char4000_5,
                               rule_details.child_num_1,
                               rule_details.rule_listed,
                               rule_details.rule_unlisted,
                               rule_details.rule_literature,
                               rule_details.child_num_24,
                               rule_details.child_num_4,
                               rule_details.rule_initial,
                               rule_details.rule_fu,
                               rule_details.child_num_7,
                               rule_details.child_num_8,
                               rule_details.child_num_10,
                               rule_details.rule_fatal,
                               rule_details.rule_lifethreatening,
                               rule_details.rule_serious,
                               rule_details.rule_nonserious,
                               rule_details.rule_preserve_lic,
                               rule_details.rule_report_formats,
                               rule_details.rule_territory_id,
                               rule_details.rule_territory_iso2,
                               obligation.duedate,
                               obligation.scheduletargetdestination_id,
                               obligation.notes,
                               obligation.license,
                               obligation.license_id,
                               obligation.incident_region_id,
                               obligation.event_fatal,
                               obligation.event_lifethreatening,
                               obligation.event_hospitalization,
                               obligation.event_disabling,
                               obligation.event_congenital,
                               obligation.event_other_serious,
                               obligation.event,
                               obligation.product,
                               obligation.unblind,
                               obligation.showpiidata,
                               obligation.event_id,
                               obligation.product_rec_id,
                               obligation.event_meddrallt,
                               obligation.incident_id,
                               obligation.incident_revision,
                               obligation.fullfil_exp_criteria,
                               obligation.event_llt_code,
                               obligation.c_1_1,
                               obligation.event_territory_id,
                               obligation.icsr_nullify_amend,
                               obligation.icsr_study_type,
                               obligation.icsr_original_sender,
                               obligation.susprod_type,
                               obligation.icsr_receipt_date,
                               obligation.incident_sender_dest_id,
                               obligation.med_confirmed,
                               obligation.license_auth_number,
                               obligation.product_master_id,
                               l_debug || 'INFO: GOM_SCHEDULE_SUBMISSION_RECORDS: GOM_SCHEDULE_SUBMISSION_RECORDS: Mismatch: Drug not administered products are excluded'
                               );
                    --
                    continue;
                elsif
                    rule_details.rule_drug_not_adm = 3
                    and obligation.susprod_type = 1
                then 
                    --
                    insert into gom_schedule_submission_records_log (
                        instance_id,
                        master_id,
                        revision,
                        rule_master_type,
                        master_orgentity_dest_id,
                        rule_master_type_id,
                        rule_id,
                        rule_title,
                        master_orgentity_id,
                        master_study_id,
                        rule_non_valid,
                        rule_non_valid_tag,
                        rule_lack_of_effect,
                        rule_lack_of_effect_smq,
                        rule_no_return_to_reg,
                        rule_med_confirmed,
                        rule_drug_not_adm,
                        rule_causality,
                        child_char255_18,
                        rule_smq,
                        rule_smq_type,
                        child_char255_35,
                        filterontag,
                        excludeontag,
                        foreign_eu_only,
                        foreign_noneu_only,
                        child_char255_9,
                        child_char4000_3,
                        child_char4000_4,
                        child_char4000_5,
                        child_num_1,
                        rule_listed,
                        rule_unlisted,
                        rule_literature,
                        child_num_24,
                        child_num_4,
                        rule_initial,
                        rule_fu,
                        child_num_7,
                        child_num_8,
                        child_num_10,
                        rule_fatal,
                        rule_lifethreatening,
                        rule_serious,
                        rule_nonserious,
                        rule_preserve_lic,
                        rule_report_formats,
                        rule_territory_id,
                        rule_territory_iso2,
                        duedate,
                        scheduletargetdestination_id,
                        notes,
                        license,
                        license_id,
                        incident_region_id,
                        event_fatal,
                        event_lifethreatening,
                        event_hospitalization,
                        event_disabling,
                        event_congenital,
                        event_other_serious,
                        event,
                        product,
                        unblind,
                        showpiidata,
                        event_id,
                        product_rec_id,
                        event_meddrallt,
                        incident_id,
                        incident_revision,
                        fullfil_exp_criteria,
                        event_llt_code,
                        c_1_1,
                        event_territory_id,
                        icsr_nullify_amend,
                        icsr_study_type,
                        icsr_original_sender,
                        susprod_type,
                        icsr_receipt_date,
                        incident_sender_dest_id,
                        med_confirmed,
                        license_auth_number,
                        product_master_id,
                        log_comment
                    ) values ( p_instance_id,
                               l_master_id,
                               l_revision,
                               rule_details.rule_master_type,
                               rule_details.master_orgentity_dest_id,
                               rule_details.rule_master_type_id,
                               rule_details.rule_id,
                               rule_details.rule_title,
                               rule_details.master_orgentity_id,
                               rule_details.master_study_id,
                               rule_details.rule_non_valid,
                               rule_details.rule_non_valid_tag,
                               rule_details.rule_lack_of_effect,
                               rule_details.rule_lack_of_effect_smq,
                               rule_details.rule_no_return_to_reg,
                               rule_details.rule_med_confirmed,
                               rule_details.rule_drug_not_adm,
                               rule_details.rule_causality,
                               rule_details.child_char255_18,
                               rule_details.rule_smq,
                               rule_details.rule_smq_type,
                               rule_details.child_char255_35,
                               rule_details.filterontag,
                               rule_details.excludeontag,
                               rule_details.foreign_eu_only,
                               rule_details.foreign_noneu_only,
                               rule_details.child_char255_9,
                               rule_details.child_char4000_3,
                               rule_details.child_char4000_4,
                               rule_details.child_char4000_5,
                               rule_details.child_num_1,
                               rule_details.rule_listed,
                               rule_details.rule_unlisted,
                               rule_details.rule_literature,
                               rule_details.child_num_24,
                               rule_details.child_num_4,
                               rule_details.rule_initial,
                               rule_details.rule_fu,
                               rule_details.child_num_7,
                               rule_details.child_num_8,
                               rule_details.child_num_10,
                               rule_details.rule_fatal,
                               rule_details.rule_lifethreatening,
                               rule_details.rule_serious,
                               rule_details.rule_nonserious,
                               rule_details.rule_preserve_lic,
                               rule_details.rule_report_formats,
                               rule_details.rule_territory_id,
                               rule_details.rule_territory_iso2,
                               obligation.duedate,
                               obligation.scheduletargetdestination_id,
                               obligation.notes,
                               obligation.license,
                               obligation.license_id,
                               obligation.incident_region_id,
                               obligation.event_fatal,
                               obligation.event_lifethreatening,
                               obligation.event_hospitalization,
                               obligation.event_disabling,
                               obligation.event_congenital,
                               obligation.event_other_serious,
                               obligation.event,
                               obligation.product,
                               obligation.unblind,
                               obligation.showpiidata,
                               obligation.event_id,
                               obligation.product_rec_id,
                               obligation.event_meddrallt,
                               obligation.incident_id,
                               obligation.incident_revision,
                               obligation.fullfil_exp_criteria,
                               obligation.event_llt_code,
                               obligation.c_1_1,
                               obligation.event_territory_id,
                               obligation.icsr_nullify_amend,
                               obligation.icsr_study_type,
                               obligation.icsr_original_sender,
                               obligation.susprod_type,
                               obligation.icsr_receipt_date,
                               obligation.incident_sender_dest_id,
                               obligation.med_confirmed,
                               obligation.license_auth_number,
                               obligation.product_master_id,
                               l_debug || 'INFO: GOM_SCHEDULE_SUBMISSION_RECORDS: GOM_SCHEDULE_SUBMISSION_RECORDS: Mismatch: Only Drug not administered products are included'
                               );
                    --
                    continue;
                elsif
                    rule_details.rule_drug_not_adm = 2
                    and obligation.susprod_type = 4
                then
                    l_supercriteria := 1;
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
                        nvl(rule_details.rule_fatal, 0) = 1
                        and ( nvl(obligation.event_fatal, 'false') = 'true' )
                    then
                        l_temp := l_temp + 1;
                    end if; -- Match on fatal  

                    if
                        nvl(rule_details.rule_lifethreatening, 0) = 1
                        and nvl(obligation.event_lifethreatening, 'false') = 'true'
                    then
                        l_temp := l_temp + 1;
                    end if; -- Match on Lifethreatening  

                    -- Serious (non-device) 
                    if
                        ( nvl(rule_details.rule_serious, 0) = 1 )
                        and ( nvl(obligation.event_hospitalization, 'false') = 'true'
                        or nvl(obligation.event_disabling, 'false') = 'true'
                        or nvl(obligation.event_congenital, 'false') = 'true'
                        or nvl(obligation.event_other_serious, 'false') = 'true' )
                    then
                        l_temp := l_temp + 1;
                    end if; -- Match on Seriousness (other than fatal and lifethreatening)  

                    if
                        nvl(rule_details.rule_nonserious, 0) = 1
                        and nvl(obligation.event_fatal, 'false') != 'true'
                        and nvl(obligation.event_lifethreatening, 'false') != 'true'
                        and nvl(obligation.event_hospitalization, 'false') != 'true'
                        and nvl(obligation.event_disabling, 'false') != 'true'
                        and nvl(obligation.event_congenital, 'false') != 'true'
                        and nvl(obligation.event_other_serious, 'false') != 'true'
                    then
                        l_temp := l_temp + 1;
                    end if; -- Match on non-serious  

                    if l_temp = 0 then  
                        --
                        insert into gom_schedule_submission_records_log (
                            instance_id,
                            master_id,
                            revision,
                            rule_master_type,
                            master_orgentity_dest_id,
                            rule_master_type_id,
                            rule_id,
                            rule_title,
                            master_orgentity_id,
                            master_study_id,
                            rule_non_valid,
                            rule_non_valid_tag,
                            rule_lack_of_effect,
                            rule_lack_of_effect_smq,
                            rule_no_return_to_reg,
                            rule_med_confirmed,
                            rule_drug_not_adm,
                            rule_causality,
                            child_char255_18,
                            rule_smq,
                            rule_smq_type,
                            child_char255_35,
                            filterontag,
                            excludeontag,
                            foreign_eu_only,
                            foreign_noneu_only,
                            child_char255_9,
                            child_char4000_3,
                            child_char4000_4,
                            child_char4000_5,
                            child_num_1,
                            rule_listed,
                            rule_unlisted,
                            rule_literature,
                            child_num_24,
                            child_num_4,
                            rule_initial,
                            rule_fu,
                            child_num_7,
                            child_num_8,
                            child_num_10,
                            rule_fatal,
                            rule_lifethreatening,
                            rule_serious,
                            rule_nonserious,
                            rule_preserve_lic,
                            rule_report_formats,
                            rule_territory_id,
                            rule_territory_iso2,
                            duedate,
                            scheduletargetdestination_id,
                            notes,
                            license,
                            license_id,
                            incident_region_id,
                            event_fatal,
                            event_lifethreatening,
                            event_hospitalization,
                            event_disabling,
                            event_congenital,
                            event_other_serious,
                            event,
                            product,
                            unblind,
                            showpiidata,
                            event_id,
                            product_rec_id,
                            event_meddrallt,
                            incident_id,
                            incident_revision,
                            fullfil_exp_criteria,
                            event_llt_code,
                            c_1_1,
                            event_territory_id,
                            icsr_nullify_amend,
                            icsr_study_type,
                            icsr_original_sender,
                            susprod_type,
                            icsr_receipt_date,
                            incident_sender_dest_id,
                            med_confirmed,
                            license_auth_number,
                            product_master_id,
                            log_comment
                        ) values ( p_instance_id,
                                   l_master_id,
                                   l_revision,
                                   rule_details.rule_master_type,
                                   rule_details.master_orgentity_dest_id,
                                   rule_details.rule_master_type_id,
                                   rule_details.rule_id,
                                   rule_details.rule_title,
                                   rule_details.master_orgentity_id,
                                   rule_details.master_study_id,
                                   rule_details.rule_non_valid,
                                   rule_details.rule_non_valid_tag,
                                   rule_details.rule_lack_of_effect,
                                   rule_details.rule_lack_of_effect_smq,
                                   rule_details.rule_no_return_to_reg,
                                   rule_details.rule_med_confirmed,
                                   rule_details.rule_drug_not_adm,
                                   rule_details.rule_causality,
                                   rule_details.child_char255_18,
                                   rule_details.rule_smq,
                                   rule_details.rule_smq_type,
                                   rule_details.child_char255_35,
                                   rule_details.filterontag,
                                   rule_details.excludeontag,
                                   rule_details.foreign_eu_only,
                                   rule_details.foreign_noneu_only,
                                   rule_details.child_char255_9,
                                   rule_details.child_char4000_3,
                                   rule_details.child_char4000_4,
                                   rule_details.child_char4000_5,
                                   rule_details.child_num_1,
                                   rule_details.rule_listed,
                                   rule_details.rule_unlisted,
                                   rule_details.rule_literature,
                                   rule_details.child_num_24,
                                   rule_details.child_num_4,
                                   rule_details.rule_initial,
                                   rule_details.rule_fu,
                                   rule_details.child_num_7,
                                   rule_details.child_num_8,
                                   rule_details.child_num_10,
                                   rule_details.rule_fatal,
                                   rule_details.rule_lifethreatening,
                                   rule_details.rule_serious,
                                   rule_details.rule_nonserious,
                                   rule_details.rule_preserve_lic,
                                   rule_details.rule_report_formats,
                                   rule_details.rule_territory_id,
                                   rule_details.rule_territory_iso2,
                                   obligation.duedate,
                                   obligation.scheduletargetdestination_id,
                                   obligation.notes,
                                   obligation.license,
                                   obligation.license_id,
                                   obligation.incident_region_id,
                                   obligation.event_fatal,
                                   obligation.event_lifethreatening,
                                   obligation.event_hospitalization,
                                   obligation.event_disabling,
                                   obligation.event_congenital,
                                   obligation.event_other_serious,
                                   obligation.event,
                                   obligation.product,
                                   obligation.unblind,
                                   obligation.showpiidata,
                                   obligation.event_id,
                                   obligation.product_rec_id,
                                   obligation.event_meddrallt,
                                   obligation.incident_id,
                                   obligation.incident_revision,
                                   obligation.fullfil_exp_criteria,
                                   obligation.event_llt_code,
                                   obligation.c_1_1,
                                   obligation.event_territory_id,
                                   obligation.icsr_nullify_amend,
                                   obligation.icsr_study_type,
                                   obligation.icsr_original_sender,
                                   obligation.susprod_type,
                                   obligation.icsr_receipt_date,
                                   obligation.incident_sender_dest_id,
                                   obligation.med_confirmed,
                                   obligation.license_auth_number,
                                   obligation.product_master_id,
                                   l_debug || 'INFO: GOM_SCHEDULE_SUBMISSION_RECORDS: Mismatch: Seriousness criteria not fulfilled' )
                                   ;
                        --
                        continue;
                    end if;  
                    -----------------------------------------------------------            
                    -- Listedness  
                    -----------------------------------------------------------    
                    select
                        max(g_k_9_i_2_r_listedness)
                    into l_listedness
                    from
                             gom_e2br3_g_k_9_i medicineincidentcausality -- If multiple, different listedness entries exist for same product/event, then take highest (= worstcase) 
                        join gom_process_master gm on gm.master_id = medicineincidentcausality.master_id
                                                      and gm.revision = medicineincidentcausality.revision
                                                      and gm.current_revision = 1
                                                      and gm.master_id = l_master_id
                    where
                            medicineincidentcausality.product_id = obligation.product_rec_id
                        and medicineincidentcausality.event_id = obligation.event_id;

                    l_temp := 0;
                    if
                        l_listedness = 1
                        and rule_details.rule_listed = 1
                    then
                        l_temp := 1; -- rule and case is listed 
                    elsif
                        l_listedness = 2
                        and rule_details.rule_unlisted = 1
                    then
                        l_temp := 1; -- rule and case is unlisted 
                    elsif nvl(l_listedness, 3) = 3 then
                        l_temp := 1; -- Case listedness unknown 
                    end if;

                    if l_temp = 0 then 
                        --
                        insert into gom_schedule_submission_records_log (
                            instance_id,
                            master_id,
                            revision,
                            rule_master_type,
                            master_orgentity_dest_id,
                            rule_master_type_id,
                            rule_id,
                            rule_title,
                            master_orgentity_id,
                            master_study_id,
                            rule_non_valid,
                            rule_non_valid_tag,
                            rule_lack_of_effect,
                            rule_lack_of_effect_smq,
                            rule_no_return_to_reg,
                            rule_med_confirmed,
                            rule_drug_not_adm,
                            rule_causality,
                            child_char255_18,
                            rule_smq,
                            rule_smq_type,
                            child_char255_35,
                            filterontag,
                            excludeontag,
                            foreign_eu_only,
                            foreign_noneu_only,
                            child_char255_9,
                            child_char4000_3,
                            child_char4000_4,
                            child_char4000_5,
                            child_num_1,
                            rule_listed,
                            rule_unlisted,
                            rule_literature,
                            child_num_24,
                            child_num_4,
                            rule_initial,
                            rule_fu,
                            child_num_7,
                            child_num_8,
                            child_num_10,
                            rule_fatal,
                            rule_lifethreatening,
                            rule_serious,
                            rule_nonserious,
                            rule_preserve_lic,
                            rule_report_formats,
                            rule_territory_id,
                            rule_territory_iso2,
                            duedate,
                            scheduletargetdestination_id,
                            notes,
                            license,
                            license_id,
                            incident_region_id,
                            event_fatal,
                            event_lifethreatening,
                            event_hospitalization,
                            event_disabling,
                            event_congenital,
                            event_other_serious,
                            event,
                            product,
                            unblind,
                            showpiidata,
                            event_id,
                            product_rec_id,
                            event_meddrallt,
                            incident_id,
                            incident_revision,
                            fullfil_exp_criteria,
                            event_llt_code,
                            c_1_1,
                            event_territory_id,
                            icsr_nullify_amend,
                            icsr_study_type,
                            icsr_original_sender,
                            susprod_type,
                            icsr_receipt_date,
                            incident_sender_dest_id,
                            med_confirmed,
                            license_auth_number,
                            product_master_id,
                            log_comment
                        ) values ( p_instance_id,
                                   l_master_id,
                                   l_revision,
                                   rule_details.rule_master_type,
                                   rule_details.master_orgentity_dest_id,
                                   rule_details.rule_master_type_id,
                                   rule_details.rule_id,
                                   rule_details.rule_title,
                                   rule_details.master_orgentity_id,
                                   rule_details.master_study_id,
                                   rule_details.rule_non_valid,
                                   rule_details.rule_non_valid_tag,
                                   rule_details.rule_lack_of_effect,
                                   rule_details.rule_lack_of_effect_smq,
                                   rule_details.rule_no_return_to_reg,
                                   rule_details.rule_med_confirmed,
                                   rule_details.rule_drug_not_adm,
                                   rule_details.rule_causality,
                                   rule_details.child_char255_18,
                                   rule_details.rule_smq,
                                   rule_details.rule_smq_type,
                                   rule_details.child_char255_35,
                                   rule_details.filterontag,
                                   rule_details.excludeontag,
                                   rule_details.foreign_eu_only,
                                   rule_details.foreign_noneu_only,
                                   rule_details.child_char255_9,
                                   rule_details.child_char4000_3,
                                   rule_details.child_char4000_4,
                                   rule_details.child_char4000_5,
                                   rule_details.child_num_1,
                                   rule_details.rule_listed,
                                   rule_details.rule_unlisted,
                                   rule_details.rule_literature,
                                   rule_details.child_num_24,
                                   rule_details.child_num_4,
                                   rule_details.rule_initial,
                                   rule_details.rule_fu,
                                   rule_details.child_num_7,
                                   rule_details.child_num_8,
                                   rule_details.child_num_10,
                                   rule_details.rule_fatal,
                                   rule_details.rule_lifethreatening,
                                   rule_details.rule_serious,
                                   rule_details.rule_nonserious,
                                   rule_details.rule_preserve_lic,
                                   rule_details.rule_report_formats,
                                   rule_details.rule_territory_id,
                                   rule_details.rule_territory_iso2,
                                   obligation.duedate,
                                   obligation.scheduletargetdestination_id,
                                   obligation.notes,
                                   obligation.license,
                                   obligation.license_id,
                                   obligation.incident_region_id,
                                   obligation.event_fatal,
                                   obligation.event_lifethreatening,
                                   obligation.event_hospitalization,
                                   obligation.event_disabling,
                                   obligation.event_congenital,
                                   obligation.event_other_serious,
                                   obligation.event,
                                   obligation.product,
                                   obligation.unblind,
                                   obligation.showpiidata,
                                   obligation.event_id,
                                   obligation.product_rec_id,
                                   obligation.event_meddrallt,
                                   obligation.incident_id,
                                   obligation.incident_revision,
                                   obligation.fullfil_exp_criteria,
                                   obligation.event_llt_code,
                                   obligation.c_1_1,
                                   obligation.event_territory_id,
                                   obligation.icsr_nullify_amend,
                                   obligation.icsr_study_type,
                                   obligation.icsr_original_sender,
                                   obligation.susprod_type,
                                   obligation.icsr_receipt_date,
                                   obligation.incident_sender_dest_id,
                                   obligation.med_confirmed,
                                   obligation.license_auth_number,
                                   obligation.product_master_id,
                                   l_debug || 'INFO: GOM_SCHEDULE_SUBMISSION_RECORDS: Mismatch: Listedness criteria not fulfilled.' )
                                   ;
                        --
                        continue; -- Skip to next record for assessment  
                    end if; 
                    -----------------------------------------------------------            
                    -- Causality  
                    -----------------------------------------------------------            
                    l_temp := 0;  

                    -- Reported - Related 
                    select
                        count(1)
                    into l_reported_causal
                    from
                             gom_e2br3_g_k_9_i medicineincidentcausality
                        join gom_process_master gm on gm.master_id = medicineincidentcausality.master_id
                                                      and gm.revision = medicineincidentcausality.revision
                                                      and gm.current_revision = 1
                                                      and gm.master_id = obligation.incident_id
                                                      and gm.revision = obligation.incident_revision
                        join gom_lv             source on source.lv_refid = 523
                                              and upper(source.lv_charval2) = upper(medicineincidentcausality.g_k_9_i_2_r_1)
                                              and source.lv_numval2 = 1 -- reported 
                        join gom_lv             result on result.lv_refid = 524
                                              and upper(result.lv_charval2) = upper(medicineincidentcausality.g_k_9_i_2_r_3) -- result 
                    where
                            result.lv_numval2 = 1
                        and medicineincidentcausality.product_id = obligation.product_rec_id
                        and medicineincidentcausality.event_id = obligation.event_id; 

                    -- Reported - Unrelated 
                    select
                        count(1)
                    into l_reported_noncausal
                    from
                             gom_e2br3_g_k_9_i medicineincidentcausality
                        join gom_process_master gm on gm.master_id = medicineincidentcausality.master_id
                                                      and gm.revision = medicineincidentcausality.revision
                                                      and gm.current_revision = 1
                                                      and gm.master_id = obligation.incident_id
                                                      and gm.revision = obligation.incident_revision
                        join gom_lv             source on source.lv_refid = 523
                                              and upper(source.lv_charval2) = upper(medicineincidentcausality.g_k_9_i_2_r_1)
                                              and source.lv_numval2 = 1 -- reported 
                        join gom_lv             result on result.lv_refid = 524
                                              and upper(result.lv_charval2) = upper(medicineincidentcausality.g_k_9_i_2_r_3) -- result                    
                    where
                            result.lv_numval2 = 2
                        and medicineincidentcausality.product_id = obligation.product_rec_id
                        and medicineincidentcausality.event_id = obligation.event_id; 

                    -- Determined - Related 
                    select
                        count(1)
                    into l_determined_causal
                    from
                             gom_e2br3_g_k_9_i medicineincidentcausality
                        join gom_process_master gm on gm.master_id = medicineincidentcausality.master_id
                                                      and gm.revision = medicineincidentcausality.revision
                                                      and gm.current_revision = 1
                                                      and gm.master_id = obligation.incident_id
                                                      and gm.revision = obligation.incident_revision
                        join gom_lv             source on source.lv_refid = 523
                                              and upper(source.lv_charval2) = upper(medicineincidentcausality.g_k_9_i_2_r_1)
                                              and source.lv_numval3 = 1 -- determined 
                        join gom_lv             result on result.lv_refid = 524
                                              and upper(result.lv_charval2) = upper(medicineincidentcausality.g_k_9_i_2_r_3) -- result                
                    where
                            result.lv_numval2 = 1
                        and medicineincidentcausality.product_id = obligation.product_rec_id
                        and medicineincidentcausality.event_id = obligation.event_id; 

                    -- Determined - Unrelated 
                    select
                        count(1)
                    into l_determined_noncausal
                    from
                             gom_e2br3_g_k_9_i medicineincidentcausality
                        join gom_process_master gm on gm.master_id = medicineincidentcausality.master_id
                                                      and gm.revision = medicineincidentcausality.revision
                                                      and gm.current_revision = 1
                                                      and gm.master_id = obligation.incident_id
                                                      and gm.revision = obligation.incident_revision
                        join gom_lv             source on source.lv_refid = 523
                                              and upper(source.lv_charval2) = upper(medicineincidentcausality.g_k_9_i_2_r_1)
                                              and source.lv_numval3 = 1 -- determined 
                        join gom_lv             result on result.lv_refid = 524
                                              and upper(result.lv_charval2) = upper(medicineincidentcausality.g_k_9_i_2_r_3) -- result 
                    where
                            result.lv_numval2 = 2
                        and medicineincidentcausality.product_id = obligation.product_rec_id
                        and medicineincidentcausality.event_id = obligation.event_id; 

                --     -- 1	Related/Related 
                --     if  
                --         instr(':'|| nvl(rule_Details.rule_causality,'') ||':', ':7:') > 0 -- This value accepts all causality values
                --         then l_temp := 1; 
                --         l_causal := 1; 
                --     elsif  
                --         instr(':'|| nvl(rule_Details.rule_causality,'') ||':', ':1:') > 0 
                --         and l_reported_causal > 0 and l_determined_causal > 0 then l_temp := 1; 
                --         l_causal := 1; 
                --     -- 2	Unknown/Related 
                --     elsif     
                --         instr(':'|| nvl(rule_Details.rule_causality,'') ||':', ':2:') > 0 
                --         and l_reported_noncausal = 0 and l_determined_causal > 0 then l_temp := 1; 
                --         l_causal := 1; 

                --     -- 3	Unrelated/Related 
                --     elsif     
                --         instr(':'|| nvl(rule_Details.rule_causality,'') ||':', ':3:') > 0  and l_reported_noncausal > 0 and l_determined_causal > 0 then l_temp := 1; 
                --         l_causal := 1; 
                --     -- 4	Related/Unrelated 
                --     elsif     
                --         instr(':'|| nvl(rule_Details.rule_causality,'') ||':', ':4:') > 0  and l_reported_causal > 0 and l_determined_noncausal > 0 then l_temp := 1; 
                -- -- 5	Unknown/Unrelated (ignore for study cases if checked in excl_unk_causal) 

                -- elsif     
                --         (obligation.icsr_study_type is null or rule_Details.ExcludeOnTag is null) and /* Please note - previously used excl_unk_causal but this is now replaced with ExcludeOnTag in the user interface (might require updates for existing customers) */

                -- instr(':'|| nvl(rule_Details.rule_causality,'') ||':', ':5:') > 0  and l_reported_causal = 0 and l_reported_noncausal = 0 and l_determined_noncausal > 0 then l_temp := 1; 
                --     -- 6	Unrelated/Unrelated 
                --     elsif     
                --         instr(':'|| nvl(rule_Details.rule_causality,'') ||':', ':6:') > 0  and l_reported_noncausal > 0 and l_determined_noncausal > 0 then l_temp := 1; 
                --     end if; 

                	   -- 7	Unknown/Unknown
                    if
                        instr(':'
                              || nvl(rule_details.rule_causality, '')
                              || ':',
                              ':7:') > 0
                        and l_reported_causal = 0
                        and l_reported_noncausal = 0
                        and l_determined_causal = 0
                        and l_determined_noncausal = 0
                    then
                        l_temp := 1;
                        l_causal := 1; 
						
						
						 -- 8	Related/Unknown
                    elsif
                        instr(':'
                              || nvl(rule_details.rule_causality, '')
                              || ':',
                              ':8:') > 0
                        and l_reported_causal > 0
                        and l_determined_causal = 0
                        and l_determined_noncausal = 0
                    then
                        l_temp := 1;
                        l_causal := 1;
						-- 9	UnRelated/Unknown
                    elsif
                        instr(':'
                              || nvl(rule_details.rule_causality, '')
                              || ':',
                              ':9:') > 0
                        and l_reported_noncausal > 0
                        and l_determined_causal = 0
                        and l_determined_noncausal = 0
                    then
                        l_temp := 1;
                        l_causal := 1; 								
						   
						  
						  -- 1	Related/Related
                    elsif
                        instr(':'
                              || nvl(rule_details.rule_causality, '')
                              || ':',
                              ':1:') > 0
                        and l_reported_causal > 0
                        and l_determined_causal > 0
                    then
                        l_temp := 1;
                        l_causal := 1; 
                    -- 2	Unknown/Related 
                    elsif
                        instr(':'
                              || nvl(rule_details.rule_causality, '')
                              || ':',
                              ':2:') > 0
                        and l_reported_noncausal = 0
                        and l_determined_causal > 0
                        and l_reported_causal = 0
                    then
                        l_temp := 1;
                        l_causal := 1; 

                    -- 3	Unrelated/Related 
                    elsif
                        instr(':'
                              || nvl(rule_details.rule_causality, '')
                              || ':',
                              ':3:') > 0
                        and l_reported_noncausal > 0
                        and l_determined_causal > 0
                    then
                        l_temp := 1;
                        l_causal := 1; 
                    -- 4	Related/Unrelated 
                    elsif
                        instr(':'
                              || nvl(rule_details.rule_causality, '')
                              || ':',
                              ':4:') > 0
                        and l_reported_causal > 0
                        and l_determined_noncausal > 0
                    then
                        l_temp := 1; 
                -- 5	Unknown/Unrelated (ignore for study cases if checked in excl_unk_causal) 
                    elsif
                        ( obligation.icsr_study_type is null
                          or rule_details.excludeontag is null )
                        and /* Please note - previously used excl_unk_causal but this is now replaced with ExcludeOnTag in the user interface (might require updates for existing customers) */
                        instr(':'
                                  || nvl(rule_details.rule_causality, '')
                                  || ':',
                                  ':5:') > 0
                        and l_reported_causal = 0
                        and l_reported_noncausal = 0
                        and l_determined_noncausal > 0
                    then
                        l_temp := 1; 
                    -- 6	Unrelated/Unrelated 
                    elsif
                        instr(':'
                              || nvl(rule_details.rule_causality, '')
                              || ':',
                              ':6:') > 0
                        and l_reported_noncausal > 0
                        and l_determined_noncausal > 0
                    then
                        l_temp := 1;
                    end if;

                    if l_temp = 0 then  
                        --
                        insert into gom_schedule_submission_records_log (
                            instance_id,
                            master_id,
                            revision,
                            rule_master_type,
                            master_orgentity_dest_id,
                            rule_master_type_id,
                            rule_id,
                            rule_title,
                            master_orgentity_id,
                            master_study_id,
                            rule_non_valid,
                            rule_non_valid_tag,
                            rule_lack_of_effect,
                            rule_lack_of_effect_smq,
                            rule_no_return_to_reg,
                            rule_med_confirmed,
                            rule_drug_not_adm,
                            rule_causality,
                            child_char255_18,
                            rule_smq,
                            rule_smq_type,
                            child_char255_35,
                            filterontag,
                            excludeontag,
                            foreign_eu_only,
                            foreign_noneu_only,
                            child_char255_9,
                            child_char4000_3,
                            child_char4000_4,
                            child_char4000_5,
                            child_num_1,
                            rule_listed,
                            rule_unlisted,
                            rule_literature,
                            child_num_24,
                            child_num_4,
                            rule_initial,
                            rule_fu,
                            child_num_7,
                            child_num_8,
                            child_num_10,
                            rule_fatal,
                            rule_lifethreatening,
                            rule_serious,
                            rule_nonserious,
                            rule_preserve_lic,
                            rule_report_formats,
                            rule_territory_id,
                            rule_territory_iso2,
                            duedate,
                            scheduletargetdestination_id,
                            notes,
                            license,
                            license_id,
                            incident_region_id,
                            event_fatal,
                            event_lifethreatening,
                            event_hospitalization,
                            event_disabling,
                            event_congenital,
                            event_other_serious,
                            event,
                            product,
                            unblind,
                            showpiidata,
                            event_id,
                            product_rec_id,
                            event_meddrallt,
                            incident_id,
                            incident_revision,
                            fullfil_exp_criteria,
                            event_llt_code,
                            c_1_1,
                            event_territory_id,
                            icsr_nullify_amend,
                            icsr_study_type,
                            icsr_original_sender,
                            susprod_type,
                            icsr_receipt_date,
                            incident_sender_dest_id,
                            med_confirmed,
                            license_auth_number,
                            product_master_id,
                            log_comment
                        ) values ( p_instance_id,
                                   l_master_id,
                                   l_revision,
                                   rule_details.rule_master_type,
                                   rule_details.master_orgentity_dest_id,
                                   rule_details.rule_master_type_id,
                                   rule_details.rule_id,
                                   rule_details.rule_title,
                                   rule_details.master_orgentity_id,
                                   rule_details.master_study_id,
                                   rule_details.rule_non_valid,
                                   rule_details.rule_non_valid_tag,
                                   rule_details.rule_lack_of_effect,
                                   rule_details.rule_lack_of_effect_smq,
                                   rule_details.rule_no_return_to_reg,
                                   rule_details.rule_med_confirmed,
                                   rule_details.rule_drug_not_adm,
                                   rule_details.rule_causality,
                                   rule_details.child_char255_18,
                                   rule_details.rule_smq,
                                   rule_details.rule_smq_type,
                                   rule_details.child_char255_35,
                                   rule_details.filterontag,
                                   rule_details.excludeontag,
                                   rule_details.foreign_eu_only,
                                   rule_details.foreign_noneu_only,
                                   rule_details.child_char255_9,
                                   rule_details.child_char4000_3,
                                   rule_details.child_char4000_4,
                                   rule_details.child_char4000_5,
                                   rule_details.child_num_1,
                                   rule_details.rule_listed,
                                   rule_details.rule_unlisted,
                                   rule_details.rule_literature,
                                   rule_details.child_num_24,
                                   rule_details.child_num_4,
                                   rule_details.rule_initial,
                                   rule_details.rule_fu,
                                   rule_details.child_num_7,
                                   rule_details.child_num_8,
                                   rule_details.child_num_10,
                                   rule_details.rule_fatal,
                                   rule_details.rule_lifethreatening,
                                   rule_details.rule_serious,
                                   rule_details.rule_nonserious,
                                   rule_details.rule_preserve_lic,
                                   rule_details.rule_report_formats,
                                   rule_details.rule_territory_id,
                                   rule_details.rule_territory_iso2,
                                   obligation.duedate,
                                   obligation.scheduletargetdestination_id,
                                   obligation.notes,
                                   obligation.license,
                                   obligation.license_id,
                                   obligation.incident_region_id,
                                   obligation.event_fatal,
                                   obligation.event_lifethreatening,
                                   obligation.event_hospitalization,
                                   obligation.event_disabling,
                                   obligation.event_congenital,
                                   obligation.event_other_serious,
                                   obligation.event,
                                   obligation.product,
                                   obligation.unblind,
                                   obligation.showpiidata,
                                   obligation.event_id,
                                   obligation.product_rec_id,
                                   obligation.event_meddrallt,
                                   obligation.incident_id,
                                   obligation.incident_revision,
                                   obligation.fullfil_exp_criteria,
                                   obligation.event_llt_code,
                                   obligation.c_1_1,
                                   obligation.event_territory_id,
                                   obligation.icsr_nullify_amend,
                                   obligation.icsr_study_type,
                                   obligation.icsr_original_sender,
                                   obligation.susprod_type,
                                   obligation.icsr_receipt_date,
                                   obligation.incident_sender_dest_id,
                                   obligation.med_confirmed,
                                   obligation.license_auth_number,
                                   obligation.product_master_id,
                                   l_debug
                                   || 'INFO: GOM_SCHEDULE_SUBMISSION_RECORDS: Mismatch: Causality criteria not fulfilled. Reported-Causal | Determined - Causal | Reported - nonCausal || Determined - nonCausal || Product_id || Event_id: '
                                   || l_reported_causal
                                   || l_determined_causal
                                   || l_reported_noncausal
                                   || l_determined_noncausal
                                   || '-'
                                   || obligation.product_rec_id
                                   || '-'
                                   || obligation.event_id );
                        --  
                        continue; -- Skip to next record for assessment  
                    end if;

                    l_temp := 0;
                end if; -- End l_superCriteria = 0 if-then block (super criteria will go directly to this part of the code and start report scheduling) 

            -----------------------------------------------------------  
            -- End detailed logic / matching - if we reach this step, the rule applies (nothing in the rule excluded the ICSR) and submission creation is started  
            -----------------------------------------------------------  
                if obligation.unblind = 1 then
                    l_blind := 0;
                elsif obligation.unblind is null then
                    l_blind := 2;
                elsif obligation.unblind = 2 then
                    l_blind := 2;
                else
                    l_blind := 1;
                end if; 

            -- Swap 1 and 2 - rules and submission forms have different labels / meaning when it comes to privacy for Yes/No
                if obligation.showpiidata = 1 then
                    l_privacy := 0;
                elsif obligation.showpiidata = 0 then
                    l_privacy := 1;
                else
                    l_privacy := obligation.showpiidata;
                end if; 

            ----------------------------------------------------------------------------- 
            -- All rules passed -> Schedule!! 
            ----------------------------------------------------------------------------- 
                halo_db_logger.write_log('ICSR', 'HALO', null, 'GOM_SCHEDULE_SUBMISSION_RECORDS', 1,
                                         'INFO: GOM_SCHEDULE_SUBMISSION_RECORDS - Scheduling check complete - checking existing submissions for '
                                         || rule_details.rule_id
                                         || '. ICSR: '
                                         || l_master_id
                                         || ' ('
                                         || l_revision
                                         || ')');

                l_prevscheduledrule := obligation.scheduletargetdestination_id; -- Flag - we use this to stop evaluating the same rule again (i.e. to stop assessment of further Events / Products) 
                l_prev_scheduledformat := rule_details.rule_report_formats;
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

                if obligation.event_hospitalization = 'true'
                or obligation.event_disabling = 'true'
                or obligation.event_congenital = 'true'
                or obligation.event_other_serious = 'true' then
                    l_serious := 1;
                end if;

                if obligation.event_fatal = 'true' then
                    l_fatal := 1;
                end if;
                if obligation.event_lifethreatening = 'true' then
                    l_lt := 1;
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
                        child_num_20 = rule_details.rule_id,
                        child_num_3 = l_blind,
                        child_num_6 = l_privacy,
                        child_num_10 = null, -- Clear downgrade check flag 
                        child_num_21 = null, -- Clear downgrade flag if set 
                        child_date_1 = null, -- Clear submission date 
                        child_date_2 = null, -- Clear authority confirmation date 
                        child_char255_5 = null, -- Clear transmission details 
                        child_char255_6 = null,
                        child_char4000_1 = null,
                        child_num_7 = obligation.event_meddrallt,
                        child_num_12 = l_serious,
                        child_num_13 = l_fatal,
                        child_num_14 = l_lt,
                        child_num_8 = l_causal,
                        child_num_9 = l_listedness,
                        child_num_11 = l_device_combination_code,
                        child_char255_10 = obligation.c_1_1,
                        child_char255_11 = obligation.fullfil_exp_criteria,
                        child_num_15 = obligation.event_territory_id,
                        child_num_18 = nvl(l_existing_subm_initial_id, l_submission_id),
                        child_num_19 = obligation.icsr_nullify_amend,
                        child_num_23 = obligation.product_master_id,
                        child_num_24 = obligation.license_id,
                        child_char255_15 = obligation.license_auth_number,
                        child_date_3 = obligation.icsr_receipt_date,
                        child_num_25 = l_revision,
                        child_char255_12 = rule_details.rule_preserve_lic
                    where
                            child_id = l_existing_subm_master_id
                        and child_current_revision = 1
                        and page_id = 116; -- Submissions 
                    gom_complete_wf_step_new_task( 
                            -- Route back to first workflow step     
                        p_wf_task_instance_id => gom_wf_current_task_inst_id(l_existing_subm_master_id),
                        p_wf_next_task_id     => gom_get_first_wf_task_id(l_wf_id), -- Send back to first task  
                        p_completed_time      => current_timestamp,
                        p_new_revision        => 0, -- Do not create a new revision 
                        p_run_automations     => 0
                    );

                    gom_process_master_aud_proc(l_existing_subm_master_id); 

            ------------------------------------------------------------------------ 
            -- Existing submission do not exist and rule Initial switch is enabled - OR existing submission exists and FU switch on rule is enabled  
            ------------------------------------------------------------------------ 
                elsif (
                    l_versionlabel = 'INITIAL'
                    and rule_details.rule_initial = 1
                )
                or (
                    l_versionlabel != 'INITIAL'
                    and rule_details.rule_fu = 1
                ) then
                    halo_db_logger.write_log('ICSR', 'HALO', null, 'GOM_SCHEDULE_SUBMISSION_RECORDS', 1,
                                             'INFO: GOM_SCHEDULE_SUBMISSION_RECORDS: Create new submission for ' || rule_details.rule_id
                                             );

                    if
                        l_currruleisserious = 0
                        and l_prevruleschedulingwasserious = 1
                    then 
                    -- Use timeline from previous submission   
                        begin
                            select
                                obligation.icsr_receipt_date + child_num_1
                            into l_submission_duedate
                            from
                                gom_process_child
                            where
                                    child_id = l_existingruleid
                                and child_current_revision = 1;

                        exception
                            when others then  
                                --
                                insert into gom_schedule_submission_records_log (
                                    instance_id,
                                    master_id,
                                    revision,
                                    rule_master_type,
                                    master_orgentity_dest_id,
                                    rule_master_type_id,
                                    rule_id,
                                    rule_title,
                                    master_orgentity_id,
                                    master_study_id,
                                    rule_non_valid,
                                    rule_non_valid_tag,
                                    rule_lack_of_effect,
                                    rule_lack_of_effect_smq,
                                    rule_no_return_to_reg,
                                    rule_med_confirmed,
                                    rule_drug_not_adm,
                                    rule_causality,
                                    child_char255_18,
                                    rule_smq,
                                    rule_smq_type,
                                    child_char255_35,
                                    filterontag,
                                    excludeontag,
                                    foreign_eu_only,
                                    foreign_noneu_only,
                                    child_char255_9,
                                    child_char4000_3,
                                    child_char4000_4,
                                    child_char4000_5,
                                    child_num_1,
                                    rule_listed,
                                    rule_unlisted,
                                    rule_literature,
                                    child_num_24,
                                    child_num_4,
                                    rule_initial,
                                    rule_fu,
                                    child_num_7,
                                    child_num_8,
                                    child_num_10,
                                    rule_fatal,
                                    rule_lifethreatening,
                                    rule_serious,
                                    rule_nonserious,
                                    rule_preserve_lic,
                                    rule_report_formats,
                                    rule_territory_id,
                                    rule_territory_iso2,
                                    duedate,
                                    scheduletargetdestination_id,
                                    notes,
                                    license,
                                    license_id,
                                    incident_region_id,
                                    event_fatal,
                                    event_lifethreatening,
                                    event_hospitalization,
                                    event_disabling,
                                    event_congenital,
                                    event_other_serious,
                                    event,
                                    product,
                                    unblind,
                                    showpiidata,
                                    event_id,
                                    product_rec_id,
                                    event_meddrallt,
                                    incident_id,
                                    incident_revision,
                                    fullfil_exp_criteria,
                                    event_llt_code,
                                    c_1_1,
                                    event_territory_id,
                                    icsr_nullify_amend,
                                    icsr_study_type,
                                    icsr_original_sender,
                                    susprod_type,
                                    icsr_receipt_date,
                                    incident_sender_dest_id,
                                    med_confirmed,
                                    license_auth_number,
                                    product_master_id,
                                    log_comment
                                ) values ( p_instance_id,
                                           l_master_id,
                                           l_revision,
                                           rule_details.rule_master_type,
                                           rule_details.master_orgentity_dest_id,
                                           rule_details.rule_master_type_id,
                                           rule_details.rule_id,
                                           rule_details.rule_title,
                                           rule_details.master_orgentity_id,
                                           rule_details.master_study_id,
                                           rule_details.rule_non_valid,
                                           rule_details.rule_non_valid_tag,
                                           rule_details.rule_lack_of_effect,
                                           rule_details.rule_lack_of_effect_smq,
                                           rule_details.rule_no_return_to_reg,
                                           rule_details.rule_med_confirmed,
                                           rule_details.rule_drug_not_adm,
                                           rule_details.rule_causality,
                                           rule_details.child_char255_18,
                                           rule_details.rule_smq,
                                           rule_details.rule_smq_type,
                                           rule_details.child_char255_35,
                                           rule_details.filterontag,
                                           rule_details.excludeontag,
                                           rule_details.foreign_eu_only,
                                           rule_details.foreign_noneu_only,
                                           rule_details.child_char255_9,
                                           rule_details.child_char4000_3,
                                           rule_details.child_char4000_4,
                                           rule_details.child_char4000_5,
                                           rule_details.child_num_1,
                                           rule_details.rule_listed,
                                           rule_details.rule_unlisted,
                                           rule_details.rule_literature,
                                           rule_details.child_num_24,
                                           rule_details.child_num_4,
                                           rule_details.rule_initial,
                                           rule_details.rule_fu,
                                           rule_details.child_num_7,
                                           rule_details.child_num_8,
                                           rule_details.child_num_10,
                                           rule_details.rule_fatal,
                                           rule_details.rule_lifethreatening,
                                           rule_details.rule_serious,
                                           rule_details.rule_nonserious,
                                           rule_details.rule_preserve_lic,
                                           rule_details.rule_report_formats,
                                           rule_details.rule_territory_id,
                                           rule_details.rule_territory_iso2,
                                           obligation.duedate,
                                           obligation.scheduletargetdestination_id,
                                           obligation.notes,
                                           obligation.license,
                                           obligation.license_id,
                                           obligation.incident_region_id,
                                           obligation.event_fatal,
                                           obligation.event_lifethreatening,
                                           obligation.event_hospitalization,
                                           obligation.event_disabling,
                                           obligation.event_congenital,
                                           obligation.event_other_serious,
                                           obligation.event,
                                           obligation.product,
                                           obligation.unblind,
                                           obligation.showpiidata,
                                           obligation.event_id,
                                           obligation.product_rec_id,
                                           obligation.event_meddrallt,
                                           obligation.incident_id,
                                           obligation.incident_revision,
                                           obligation.fullfil_exp_criteria,
                                           obligation.event_llt_code,
                                           obligation.c_1_1,
                                           obligation.event_territory_id,
                                           obligation.icsr_nullify_amend,
                                           obligation.icsr_study_type,
                                           obligation.icsr_original_sender,
                                           obligation.susprod_type,
                                           obligation.icsr_receipt_date,
                                           obligation.incident_sender_dest_id,
                                           obligation.med_confirmed,
                                           obligation.license_auth_number,
                                           obligation.product_master_id,
                                           'ERROR: GOM_SCHEDULE_SUBMISSION_RECORDS - Unable to get timeline for downgrade report. Rule: '
                                           || l_existingruleid
                                           || '. Existing Submission: '
                                           || l_downgrade_submission_id
                                           || '. Details: '
                                           || dbms_utility.format_error_backtrace );
                                --  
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
                                                || ' Auto-scheduled. HALO ICSR requirement: '
                                                || rule_details.rule_title, 1, 254),
                        p_submissionreqrecordid => null,
                        p_orgentity_dest        => l_ruledestinationid,
                        p_submission_id         => l_submission_id, -- Returns the submission record ID  
                        p_submission_type       => null,
                        p_master_wf_id          => rule_details.child_char255_9,
                        p_master_coreprocess    => 3, -- Submissions  
                        p_report_form           => l_subm_master_type,
                        p_parent_id             => l_master_id,
                        p_master_user_id        => null,
                        p_master_orgentity_id   => rule_details.master_orgentity_id,
                        p_master_title          => substr(l_versionlabel
                                                 || ' Auto-scheduled. Requirement: '
                                                 || rule_details.rule_title, 1, 254),
                        p_master_study_id       => rule_details.master_study_id,
                        p_master_notes          => obligation.notes,
                        p_blind                 => l_blind,
                        p_privacy               => l_privacy,
                        p_rule_id               => rule_details.rule_id,
                        p_rule_downgrade        => null, -- Initial submission - should never be a downgrade 
                        p_icsr_revision         => l_revision,
                        p_exp_criteria          => 'true' --Set C.1.7 to always yes for auto-scheduled submissions
                    );

                    l_debug := l_debug
                               || '. '
                               || 'New submission created: '
                               || l_submission_id
                               || '. ';
                    if
                        l_versionlabel != 'INITIAL'
                        and rule_details.rule_fu = 1
                    then
                        halo_db_logger.write_log('ICSR', 'HALO', null, 'GOM_SCHEDULE_SUBMISSION_RECORDS', 1,
                                                 'INFO: GOM_SCHEDULE_SUBMISSION_RECORDS: FU submission '
                                                 || l_submission_id
                                                 || ' created for rule ID '
                                                 || rule_details.rule_id
                                                 || ' and case ID '
                                                 || l_master_id);
                    end if;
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
                                gxt_master_id = rule_details.rule_id
                            and gxt_revision = gom_current_prec_revision(rule_details.rule_id);  

                    -- Add submission form details
                    update gom_process_child
                    set
                        child_num_10 = null, -- Clear downgrade check flag 
                        child_num_7 = obligation.event_meddrallt,
                        child_num_12 = l_serious,
                        child_num_13 = l_fatal,
                        child_num_14 = l_lt,
                        child_num_8 = l_causal,
                        child_num_9 = l_listedness,
                        child_num_11 = l_device_combination_code,
                        child_char255_10 = obligation.c_1_1,
                        child_char255_11 = obligation.fullfil_exp_criteria,
                        child_num_17 = l_existing_subm_version,
                        child_num_15 = obligation.event_territory_id,
                        child_num_18 = nvl(l_existing_subm_initial_id, l_submission_id),
                        child_num_19 = obligation.icsr_nullify_amend,
                        child_num_23 = obligation.product_master_id,
                        child_num_24 = obligation.license_id,
                        child_char255_15 = obligation.license_auth_number,
                        child_date_3 = obligation.icsr_receipt_date,
                        child_char255_12 = rule_details.rule_preserve_lic
                    where
                            child_id = l_submission_id
                        and child_current_revision = 1
                        and page_id = 116;  
                    -----------------------------------------------------------            
                    -- Start workflow  
                    -----------------------------------------------------------            
                    gom_wf_new_task_instance(
                        task_id                => gom_get_first_wf_task_id(rule_details.child_char255_9),
                        workflow_id            => rule_details.child_char255_9,
                        processrecord_id       => l_submission_id,
                        processrecord_revision => 1,
                        p_run_automations      => 0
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
                    --
                    insert into gom_schedule_submission_records_log (
                        instance_id,
                        master_id,
                        revision,
                        rule_master_type,
                        master_orgentity_dest_id,
                        rule_master_type_id,
                        rule_id,
                        rule_title,
                        master_orgentity_id,
                        master_study_id,
                        rule_non_valid,
                        rule_non_valid_tag,
                        rule_lack_of_effect,
                        rule_lack_of_effect_smq,
                        rule_no_return_to_reg,
                        rule_med_confirmed,
                        rule_drug_not_adm,
                        rule_causality,
                        child_char255_18,
                        rule_smq,
                        rule_smq_type,
                        child_char255_35,
                        filterontag,
                        excludeontag,
                        foreign_eu_only,
                        foreign_noneu_only,
                        child_char255_9,
                        child_char4000_3,
                        child_char4000_4,
                        child_char4000_5,
                        child_num_1,
                        rule_listed,
                        rule_unlisted,
                        rule_literature,
                        child_num_24,
                        child_num_4,
                        rule_initial,
                        rule_fu,
                        child_num_7,
                        child_num_8,
                        child_num_10,
                        rule_fatal,
                        rule_lifethreatening,
                        rule_serious,
                        rule_nonserious,
                        rule_preserve_lic,
                        rule_report_formats,
                        rule_territory_id,
                        rule_territory_iso2,
                        duedate,
                        scheduletargetdestination_id,
                        notes,
                        license,
                        license_id,
                        incident_region_id,
                        event_fatal,
                        event_lifethreatening,
                        event_hospitalization,
                        event_disabling,
                        event_congenital,
                        event_other_serious,
                        event,
                        product,
                        unblind,
                        showpiidata,
                        event_id,
                        product_rec_id,
                        event_meddrallt,
                        incident_id,
                        incident_revision,
                        fullfil_exp_criteria,
                        event_llt_code,
                        c_1_1,
                        event_territory_id,
                        icsr_nullify_amend,
                        icsr_study_type,
                        icsr_original_sender,
                        susprod_type,
                        icsr_receipt_date,
                        incident_sender_dest_id,
                        med_confirmed,
                        license_auth_number,
                        product_master_id,
                        log_comment
                    ) values ( p_instance_id,
                               l_master_id,
                               l_revision,
                               rule_details.rule_master_type,
                               rule_details.master_orgentity_dest_id,
                               rule_details.rule_master_type_id,
                               rule_details.rule_id,
                               rule_details.rule_title,
                               rule_details.master_orgentity_id,
                               rule_details.master_study_id,
                               rule_details.rule_non_valid,
                               rule_details.rule_non_valid_tag,
                               rule_details.rule_lack_of_effect,
                               rule_details.rule_lack_of_effect_smq,
                               rule_details.rule_no_return_to_reg,
                               rule_details.rule_med_confirmed,
                               rule_details.rule_drug_not_adm,
                               rule_details.rule_causality,
                               rule_details.child_char255_18,
                               rule_details.rule_smq,
                               rule_details.rule_smq_type,
                               rule_details.child_char255_35,
                               rule_details.filterontag,
                               rule_details.excludeontag,
                               rule_details.foreign_eu_only,
                               rule_details.foreign_noneu_only,
                               rule_details.child_char255_9,
                               rule_details.child_char4000_3,
                               rule_details.child_char4000_4,
                               rule_details.child_char4000_5,
                               rule_details.child_num_1,
                               rule_details.rule_listed,
                               rule_details.rule_unlisted,
                               rule_details.rule_literature,
                               rule_details.child_num_24,
                               rule_details.child_num_4,
                               rule_details.rule_initial,
                               rule_details.rule_fu,
                               rule_details.child_num_7,
                               rule_details.child_num_8,
                               rule_details.child_num_10,
                               rule_details.rule_fatal,
                               rule_details.rule_lifethreatening,
                               rule_details.rule_serious,
                               rule_details.rule_nonserious,
                               rule_details.rule_preserve_lic,
                               rule_details.rule_report_formats,
                               rule_details.rule_territory_id,
                               rule_details.rule_territory_iso2,
                               obligation.duedate,
                               obligation.scheduletargetdestination_id,
                               obligation.notes,
                               obligation.license,
                               obligation.license_id,
                               obligation.incident_region_id,
                               obligation.event_fatal,
                               obligation.event_lifethreatening,
                               obligation.event_hospitalization,
                               obligation.event_disabling,
                               obligation.event_congenital,
                               obligation.event_other_serious,
                               obligation.event,
                               obligation.product,
                               obligation.unblind,
                               obligation.showpiidata,
                               obligation.event_id,
                               obligation.product_rec_id,
                               obligation.event_meddrallt,
                               obligation.incident_id,
                               obligation.incident_revision,
                               obligation.fullfil_exp_criteria,
                               obligation.event_llt_code,
                               obligation.c_1_1,
                               obligation.event_territory_id,
                               obligation.icsr_nullify_amend,
                               obligation.icsr_study_type,
                               obligation.icsr_original_sender,
                               obligation.susprod_type,
                               obligation.icsr_receipt_date,
                               obligation.incident_sender_dest_id,
                               obligation.med_confirmed,
                               obligation.license_auth_number,
                               obligation.product_master_id,
                               'ERROR: GOM_SCHEDULE_SUBMISSION_RECORD: Scheduling failed unexpectedly: ' || l_debug );
                    --  
                    raise;
            end; 

            --
            insert into gom_schedule_submission_records_log (
                instance_id,
                master_id,
                revision,
                rule_master_type,
                master_orgentity_dest_id,
                rule_master_type_id,
                rule_id,
                rule_title,
                master_orgentity_id,
                master_study_id,
                rule_non_valid,
                rule_non_valid_tag,
                rule_lack_of_effect,
                rule_lack_of_effect_smq,
                rule_no_return_to_reg,
                rule_med_confirmed,
                rule_drug_not_adm,
                rule_causality,
                child_char255_18,
                rule_smq,
                rule_smq_type,
                child_char255_35,
                filterontag,
                excludeontag,
                foreign_eu_only,
                foreign_noneu_only,
                child_char255_9,
                child_char4000_3,
                child_char4000_4,
                child_char4000_5,
                child_num_1,
                rule_listed,
                rule_unlisted,
                rule_literature,
                child_num_24,
                child_num_4,
                rule_initial,
                rule_fu,
                child_num_7,
                child_num_8,
                child_num_10,
                rule_fatal,
                rule_lifethreatening,
                rule_serious,
                rule_nonserious,
                rule_preserve_lic,
                rule_report_formats,
                rule_territory_id,
                rule_territory_iso2,
                duedate,
                scheduletargetdestination_id,
                notes,
                license,
                license_id,
                incident_region_id,
                event_fatal,
                event_lifethreatening,
                event_hospitalization,
                event_disabling,
                event_congenital,
                event_other_serious,
                event,
                product,
                unblind,
                showpiidata,
                event_id,
                product_rec_id,
                event_meddrallt,
                incident_id,
                incident_revision,
                fullfil_exp_criteria,
                event_llt_code,
                c_1_1,
                event_territory_id,
                icsr_nullify_amend,
                icsr_study_type,
                icsr_original_sender,
                susprod_type,
                icsr_receipt_date,
                incident_sender_dest_id,
                med_confirmed,
                license_auth_number,
                product_master_id,
                log_comment
            ) values ( p_instance_id,
                       l_master_id,
                       l_revision,
                       rule_details.rule_master_type,
                       rule_details.master_orgentity_dest_id,
                       rule_details.rule_master_type_id,
                       rule_details.rule_id,
                       rule_details.rule_title,
                       rule_details.master_orgentity_id,
                       rule_details.master_study_id,
                       rule_details.rule_non_valid,
                       rule_details.rule_non_valid_tag,
                       rule_details.rule_lack_of_effect,
                       rule_details.rule_lack_of_effect_smq,
                       rule_details.rule_no_return_to_reg,
                       rule_details.rule_med_confirmed,
                       rule_details.rule_drug_not_adm,
                       rule_details.rule_causality,
                       rule_details.child_char255_18,
                       rule_details.rule_smq,
                       rule_details.rule_smq_type,
                       rule_details.child_char255_35,
                       rule_details.filterontag,
                       rule_details.excludeontag,
                       rule_details.foreign_eu_only,
                       rule_details.foreign_noneu_only,
                       rule_details.child_char255_9,
                       rule_details.child_char4000_3,
                       rule_details.child_char4000_4,
                       rule_details.child_char4000_5,
                       rule_details.child_num_1,
                       rule_details.rule_listed,
                       rule_details.rule_unlisted,
                       rule_details.rule_literature,
                       rule_details.child_num_24,
                       rule_details.child_num_4,
                       rule_details.rule_initial,
                       rule_details.rule_fu,
                       rule_details.child_num_7,
                       rule_details.child_num_8,
                       rule_details.child_num_10,
                       rule_details.rule_fatal,
                       rule_details.rule_lifethreatening,
                       rule_details.rule_serious,
                       rule_details.rule_nonserious,
                       rule_details.rule_preserve_lic,
                       rule_details.rule_report_formats,
                       rule_details.rule_territory_id,
                       rule_details.rule_territory_iso2,
                       obligation.duedate,
                       obligation.scheduletargetdestination_id,
                       obligation.notes,
                       obligation.license,
                       obligation.license_id,
                       obligation.incident_region_id,
                       obligation.event_fatal,
                       obligation.event_lifethreatening,
                       obligation.event_hospitalization,
                       obligation.event_disabling,
                       obligation.event_congenital,
                       obligation.event_other_serious,
                       obligation.event,
                       obligation.product,
                       obligation.unblind,
                       obligation.showpiidata,
                       obligation.event_id,
                       obligation.product_rec_id,
                       obligation.event_meddrallt,
                       obligation.incident_id,
                       obligation.incident_revision,
                       obligation.fullfil_exp_criteria,
                       obligation.event_llt_code,
                       obligation.c_1_1,
                       obligation.event_territory_id,
                       obligation.icsr_nullify_amend,
                       obligation.icsr_study_type,
                       obligation.icsr_original_sender,
                       obligation.susprod_type,
                       obligation.icsr_receipt_date,
                       obligation.incident_sender_dest_id,
                       obligation.med_confirmed,
                       obligation.license_auth_number,
                       obligation.product_master_id,
                       'INFO: GOM_SCHEDULE_SUBMISSION_RECORDS: Scheduling process completed. ' || l_debug );
            --  
            commit; /* Avoid overloading the temp tablespace */
        end loop;

    end loop;

   --------------------------------------------------- 
   -- Downgrade applicable records 
   --------------------------------------------------- 
    if
        l_downgrade_in_scope = 1
        and nvl(
            gom_get_common_profile_value('Auto scheduling', 'Disable downgrade logic'),
            '0'
        ) = '0'
    then 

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
                    p_new_revision        => 0, -- Do not create a new revision 
                    p_run_automations     => 0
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
                    l_icsr_receipt_date + child_num_1
                into l_downgrade_duedate
                from
                    gom_process_child
                where
                        child_id = l_existingruleid
                    and child_current_revision = 1;

            exception
                when others then
                    halo_db_logger.write_log('ICSR', 'HALO', null, 'GOM_SCHEDULE_SUBMISSION_RECORDS', 4,
                                             'ERROR: GOM_SCHEDULE_SUBMISSION_RECORDS - Unable to get timeline for downgrade report. Rule: '
                                             || l_existingruleid
                                             || '. Existing Submission: '
                                             || l_downgrade_submission_id
                                             || '. Details: '
                                             || sqlerrm);

                    l_downgrade_duedate := current_date + gom_get_common_profile_value(
                        parameter => 'Auto scheduling',
                        key       => 'Downgrade timeline',
                        flip      => 0
                    );

            end;

            if l_downgrade_record is not null then
                halo_db_logger.write_log('ICSR', 'HALO', null, 'GOM_SCHEDULE_SUBMISSION_RECORDS', 1,
                                         'INFO: GOM_SCHEDULE_SUBMISSION_RECORDS - Downgraded the record: '
                                         || l_downgrade_record
                                         || ', l_downgrade_submission_approved: '
                                         || l_downgrade_submission_approved
                                         || ', l_subm_record_locked: '
                                         || l_subm_record_locked
                                         || ', l_existing_subm_version: '
                                         || l_existing_subm_version
                                         || ', master_parent_id: '
                                         || l_master_id);
            end if;
       -- Update submission record details 
            update gom_process_master
            set
                master_title = substr('DOWNGRADE: ' || replace(master_title, 'Copy of '),
                                      1,
                                      255), 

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
            master_notes = 'The ICSR has been updated - the report might need re-generation'
        where
                master_id = l_downgrade_submission_id
            and current_revision = 1;

        gom_process_master_aud_proc(l_downgrade_submission_id);
    end loop;

    if l_debug is null then -- No rules in scope - nothing to process  
        halo_db_logger.write_log('ICSR', 'HALO', null, 'GOM_SCHEDULE_SUBMISSION_RECORDS', 1,
                                 'INFO: GOM_SCHEDULE_SUBMISSION_RECORDS - Scheduling details: '
                                 || 'ICSR: '
                                 || l_master_id
                                 || ' ('
                                 || l_revision
                                 || '). No applicable rules found.');

        gom_update_task_notes(
            p_instance_id  => p_instance_id,
            p_flag         => 0,
            p_notes        => 'Auto-scheduling automation executed: No applicable rules found',
            p_pending_jobs => 0
        );

    else  
            -- Mark end of processing for this particular ICSR / record  
        halo_db_logger.write_log('ICSR', 'HALO', null, 'GOM_SCHEDULE_SUBMISSION_RECORDS', 1,
                                 'INFO: GOM_SCHEDULE_SUBMISSION_RECORDS - Scheduling complete: '
                                 || 'ICSR: '
                                 || l_master_id
                                 || ' ('
                                 || l_revision
                                 || ')');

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
        halo_db_logger.write_log('ICSR', 'HALO', null, 'GOM_SCHEDULE_SUBMISSION_RECORDS', 4,
                                 'ERROR: GOM_SCHEDULE_SUBMISSION_RECORDS - ICSR: '
                                 || l_master_id
                                 || ' '
                                 || sqlerrm
                                 || '. After: '
                                 || l_debug);

        gom_update_task_notes(
            p_instance_id  => p_instance_id,
            p_flag         => 1,
            p_notes        => 'Auto-scheduling failed unexpectedly. Please see the application log for details',
            p_pending_jobs => 0
        );

end;
/

