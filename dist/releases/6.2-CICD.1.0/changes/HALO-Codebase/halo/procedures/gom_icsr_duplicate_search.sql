-- liquibase formatted sql
-- changeset HALO:1764324936146 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_icsr_duplicate_search.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_icsr_duplicate_search.sql:null:4392f1d200fb11fe054810640005e5e5c6801390:create

create or replace procedure halo.gom_icsr_duplicate_search (
    p_instance_id     number,
    p_rerun           number default 0,
    p_workflow_id     number default null,
    p_limittokeywords varchar2 default null
) is 
------------------------------------------------ 
-- Purpose:            Performs duplicate search and either flags the record for manual processing - or forwards to next step (according to threathold System configuration > ICSR Duplicate search > Limit)
-- Input/Output:       p_instance_id: The ID of the workflow task instance triggering the update. If a true FU is found (using WWUID keywords) the case is automatically tagged as Follow-up and added as child to the Intial record
--                     p_rerun: If 1, then only refresh the duplicate search result. No other logic triggered. 
 
-- Changes:            1.0, 2021-02-21 Created (PSP) 
--                     1.0, 2021-12-03 HLP-140: Added scoring
--                     1.1, 2021-12-14 PSP, Updated notes to make it more readable.   
--                     1.2, 2021-12-15 PSP, Added new switch to set max no. of records to return    
--                     1.3, 2021-12-17 (PSP) Added call to central task note update function 
--                     1.4, 2022-01-03 (PSP) Updated dup. / FU logic to link using the new link table instead of parent/child linking     
--                     1.5, 2022-01-22 (PSP) Added "Automatic Duplicate" / "Automatic Follow up" tags for duplicate and FU to be able to trend on automatic vs. manually linked cases
--                     1.6, 2022-02-04 (PSP) Update aggregation of keywords to support +4000 aggregations
--                     1.7, 2022-02-09 PSP: Updated to skip dup. search if the duplicate search tag is blank
--                     1.8, 2022-03-31 PSP: Updated to auto-accept FU if received with the same WWUID
--                     1.9, 2022-04-11 PSP: Minor updates of comments to fix issue with deployment scripts (procedure breaks when the APEX deployments run) 
--                     1.10, 2022-04-18 PSP: Resolved data bug with master_deactivated filter   
--                     1.11, 2022-05-06 PSP: HLP-1064: Added filter to stop auto-processing of same WWUID cases if sender is different from the original case                  
--                     1.12, 2022-08-08 PSP: HLP-1983: Added the WWUID in the count of matches (but keeping it out of the total number of potential matches)
--                                                          Updated automated FU to support Device cases of "Follow up" type
--                                                          Updated total potential keyword count to use scores
--                     1.13, 2022-08-22 PSP: HLP-2104: Updated to not mark a Follow-up device case as auto-duplicate)
--                     1.14, 2022-09-09 PSP: HLP-2104: Updated to not mark a Follow-up device case as auto-duplicate
--                     1.15, 2022-10-03 PSP: HLP-2236: Updated to auto-merge devices only if the Auto-merge keyword is applied
--                     1.16, 2022-10-13 PSP: HLP-2454: Added extra error logging
--                     1.17, 2022-11-03 PSP: Updated to count blank / missing keywords as mismatches rather than ignore in the overall count (GE 25/10 - Device cases incorrectly identified as duplicates)
--                     1.18, 2022-10-13 PSP: HLP-2454: Added workflow completion (step) on error scenarios
--                     1.19, 2022-11-15 PSP: HLP-2831: Updated logic to stop (in dup. search) if WWUID matches but merging is not applicable
--                     1.20, 2022-11-21 PSP: HLP-2831: Updated to flag record when FU is detected but auto-merging is off
--                     1.21, 2022-11-25 PSP: HLP-2943: Corrected error in auto-merge check (using context instead of value)
--                     1.22, 2023-01-31 PSP: HLP-3675: Added feature to create html table from the dup-search result (optional, controlled by dup. search codelist)
--                     1.23, 2023-02-16 PSP: HLP-3209: Updated to close previous, unprocessed (open) FU versions when merging
--                     1.24, 2023-02-19 PSP: HLP-3196: Added attachment cloning into auto-merged record (copy from FU to initial)
--                     1.25, 2023-02-20 PSP: HLP-3766: Added l_alwaysCompleteWorkflow, l_PossibleDupTag (this new config. can be used to progress the dup. search step also when duplicates are found)
--                     1.26, 2023-03-13 PSP: HLP-3505: Added special logic for substance matching + matching on E2BR3 ref. IDs
--                     1.27, 2023-03-15 PSP: HLP-4201: Added option to configure the target worfklow (configurable via the duplicate search config. codelist)
--                     1.28, 2023-03-21 PSP: HLP-3882: Bug fix for "Later FU received logic"
--                     1.29, 2023-03-23 PSP: HLP-4359: Bug fix to make sure FU also respects the workflow switch introduced in 1.27
--                     1.30, 2023-04-07 PSP: HLP-3505: Minor correction to substance search logic
--                     1.31, 2023-04-23 PSP: HLP-4586: Minor update to the retrieval of dup search switches (defaulting target workflow to null if not found - previously defaulting to "0") 
--                     1.32, 2023-04-26 AJ : HLP-3959: Auto-merge select the workflow task id from config insted of restarting from first step
--                     1.33, 2023-04-28 AJ : HLP-3959: Preserved the existing logic in case no config provided for restart workflow task id
--                     1.34, 2023-05-16 PSP: HLP-4398: Updated to run both FU linking and dup. search to allow for scenarios where FU makes an existing record a duplicate. 
--                     1.35, 2023-05-22 PSP: Updated the secondary duplicate search to use c.1.1 and c.1.8.1 when comparing to other source ids (minor adjustment to HLP-3505)
--                     1.36, 2023-06-04 PSP: HLP-5131 Auto-merge if same sender now possible to turn off with duplicate search config. code list
--                     1.37, 2023-06-04 PSP: HLP-5233: Fixing logic breach in the and/or grouping of the new FU options linking on ref. types 
--                     1.38, 2023-06-05 PSP: HLP-5233: Additional update in relation to HLP-5131: Added call to execute keywords before auto-merge
--                     1.39, 2023-07-17 VK:  HLP-5567: Added logic that C_1_10_R and H_4 fields are updated with follow up data
 
--                     1.40, 2023-07-25 PSP: HLP-5835 Added list of matching keywords to output 
--                     1.41, 2023-08-07 SB:  HLP-5993: Added columns name in insert statement.
--                     1.42, 2023-08-20 PSP: HLP-6148: Added workflow task in the search result output, Revision added to title column, Added reset of c.1.4 and c.1.8.1 after auto-merging (preserve original value)
--                     1.43, 2023-08-21 PSP: HLP-5926: Fixed error in the logic when not configuring a target workflow ID.
--                     1.44, 2023-08-23 PSP: HLP-6162: Updated reference search logic (flipped (search from c.1.1/c.1.8.1 into refs, and only for specific ref. types/sources)) 
--                     1.45, 2023-08-25 PSP: HLP-6214: Updated to flag instance to stop also when no duplicates are found (the last part of the proc. will clear and progress if other conditions are also not fulfilled) 
--                     1.46, 2023-08-30 PSP: HLP-6258 - Added restore of c.1.1 after auto-merge 
--                     1.47, 2023-09-01 PSP: HLP-6265 - Added merge of previous values of references when auto-merging 
--                     1.48, 2023-08-30 VK:  HLP-6251: Added logic to close FU cases and route them to the workflow defined in refid 100129. If no WF is defined, cases will be closed and left in the same WF
--                     1.49, 2023-09-01 VK:  HLP-6178: Updated logic for keyword scoring in situations where keyword score changes between cases we are comparing. Only the keyword that have a higher or equal score will be considered
--                     1.50, 2023-09-06, PSP: HLP-6162: Adjusted ref. type search to accept the source to be a partial match (instr) - see l_E2BRefTypeSearch
--                     1.51, 2023-09-13, PSP: HLP-6251: Updated the auto-merge logic: Code that updates the master_wf_id removed - it is handled by the completion calls. 
--                                                      Additionally, the completion of the incoming / FU record should not do a full workflow closure - rather it should just complete the current step, leaving it to the routing rules subsequently to figure where to send the case. This gives us the flexibility to configure - per customer - where to push different FU types.
--                                                      This logic already sits at the end of the automation and additional complete-all call at the end of the auto-merge                                                   
--                     1.52, 2023-09-23, PSP: HLP-6470, replaced union all with union. Replaced is null with nvl(.., ..) = ''
--                     1.53, 2023-09-27, PSP: HLP-6251: Corrected nvl() condition to run around the entire SQL statement that fetches the wf_id - when running inside, the wf_id can end up being blank.
--                     1.54, 2023-10-03, PSP, Performance optim. 
--                     1.55, 2023-10-04, PSP, HLP-6541, Updated  l_E2BRefTypeSearch match to use instr instead of direct match
--                     1.56, 2023-10-12, psp, HLP-6619 incl. merge with HLP-6609 
--                     1.57, 2023-10-17, psp, Re-instated max 100% limit for match score (fallen of in previous merge) and fixed default error (defaulting score to 0 rather than 1)  
--                     1.58, 2023-11-01, psp, Added c_1_8_2 in the values to re-store after auto-merge HLP-6920
--                                            Add incoming c.1.1 and c.1.8.1 to the master case source identifiers - using the l_E2BRefTypeSearch value (configurable) as source  
--                                            Remove addition of FU master title as linked record in the initial case (in GOM_E2BR3_C_1_10_R)  
--                                            Added substances to the matching keywords column       
--                                            Added p_rerun parameter 
--                                            General bug fix for substance search - added missing where clause  
--                                            Added support for drop-down to select the duplicate search code list config. to use
--                                            Updated to filter out CLASSIFICATIONS when showing "matching keywords"  
--                                            Updated substance search to use the coded case data. Added substance group to the output (keywords) 
--                      1.59, 2023-11-26, psp, HLP-6920 Error in ignore case logic for l_E2BRefTypeSearch fixed.   
--                      1.60, 2023-12-10, PSP, HLP-6920 Added limit to keywords drop-down support (p_limitToKeywords)      
--                      1.61, 2023-12-19, Amit, HLP-7482 Added score in Matching substance groups: x (score).           
--                      1.62, 2023-12-20, PSP, HLP-7342 Moved the section that adds other source identifiers to master case (from FU) - from auto-merge into the general section (should run whenever a parent is available)
--                      1.63, 2024-01-09, PSP, HLP-7646 Updated substance search to be able to show substances also when not counting in the score.
--                      1.64, 2024-01-13, PSP, HLP-5482: Do NOT insert FU case details in GOM_E2BR3_C_1_10_R, additional controls added to avoid duplication of existing c.1.1 and c.1.8.1 values in source IDs and linked reports                 
--                                                       -- Added switch to control updates of h.4 fields (defaults to ON)   
--                      1.65, 2024-01-15, PSP, HLP-7477, Updated substance search to including "Interacting" products. Removed case sensitiveness on c.1.1 and c.1.8.1
--                      1.66, 2024-01-20, PSP, HLP-7782, updated to use the score of the incoming keywords when calulating match score. Only show results with a match score > 0
--                      1.67, 2024-01-21, PSP, HLP-5482, Consolidated the ref. update logic in new procdure: GOM_ICSR_SYNC_CASE_REFERENCES    
--                      1.68, 2024-02-28, PSP, HLP-8165, CRITICAL - Added missing where clause on master title update statement (Se hlp-8165 comment)            
--                      1.69, 2024-05-15 PSP: https://insife.atlassian.net/browse/HLP-9113, Updated to up-version master when linking an FU
--                      1.70, 2024-09-23, PSP, HLP-8753, Refactored SQL for finding cases based on references / source identifiers.
--                      1.71, 2025-03-03, LS, HLP-12698, removed the first restart of workflow, added logic in completeing FUs of parent case to not look at FUs that have tag l_PossibleDupValue
--                      2.0,  2025-06-05, GK: MHRA Upgrade merge
 
------------------------------------------------  

    l_master_id                  number := gom_get_instance_master_id(p_instance_id);
    l_master_core_process_id     number;
    l_revision                   number := gom_current_prec_revision(l_master_id);
    l_existingrecnewrevision     number;
    l_bestpct                    number := 0;
    l_error                      clob;
    l_threshold                  number;
    l_maxduplicatescount         number;
    l_follow_up_tag_value        varchar2(20) := 'Follow up';
    l_automerge_tag_value        varchar2(100) := 'Auto-merge'; -- If applied, case will be auto-merged (for ICSR, additional options apply)
    l_autofollow_up_tag_value    varchar2(20) := 'Automated Follow up'; -- Applied if case is automatically tag as FU
    l_possibledupvalue           varchar2(100) := 'Possible duplicates';
    l_generatehtmlresult         number := 0;
    l_generatehtmlresulttemplate number := 0;
    l_completewfstep             number := 0; -- Used to know if we should complete the workflow when processing is done
    l_disablefudetailsh4         number := nvl(
        gom_get_common_profile_value('Duplicate search (global)', 'Disable population of H.4 comments'),
        0
    );
    l_linktype                   varchar2(500);
    l_linkicsrtype               varchar2(500);
    l_wwuid_tag_context          varchar2(20) := 'WWUID';
    l_dup_tag_value              varchar2(20) := 'Duplicate';
    l_autodup_tag_value          varchar2(20) := 'Automatic Duplicate';
    l_dup_tag_context            varchar2(20) := 'DUP-SEARCH-ID';
    l_master_parent_id           number;
    l_wwuid                      varchar2(500);
    l_dupid                      varchar2(500);
    l_existinglink               number;
    l_existing_wf_id             number;
    l_existingrepdestination     number; -- Used for comparison of senders (HALO rep. destinations hold the sender!)
    l_incomingrepdestination     number;
    l_automerge                  number := -1;
    l_totalpossiblekwcount       number;
    l_alwayscompleteworkflow     number := 0;
    l_substancesearch            number := null;
    l_e2breftypesearch           gom_lv.lv_charval1%type := null;
    l_dupsearchwf                number := null;
    l_restart_workflow_task_id   number;
    l_dupsearchskipsamesender    varchar2(5) := nvl(
        halo.gom_get_common_profile_value('Duplicate search (global)', 'Disable auto-merge on same sender'),
        0
    );
    l_h4_temp                    clob;
    l_h4_note                    clob;
begin 
    -- Get core process and rep. destination of the incoming record
    select
        master_coreprocess,
        master_orgentity_dest_id
    into
        l_master_core_process_id,
        l_incomingrepdestination
    from
        gom_process_master
    where
            current_revision = 1
        and master_id = l_master_id;
 
    -- Get duplicate search limits and settings from code list (use current case workflow if not provided via p_workflow_id)
    begin
        select
            lv_numval2,
            lv_numval4,
            to_number(lv_charval1),
            nvl(to_number(lv_charval2), 0),
            to_number(lv_charval3),
            nvl(to_number(lv_charval4), 0),
            nvl(to_number(lv_charval5), 0),
            lv_charval6,
            to_number(lv_charval7)
        into
            l_threshold,
            l_totalpossiblekwcount,
            l_maxduplicatescount,
            l_generatehtmlresult,
            l_generatehtmlresulttemplate,
            l_alwayscompleteworkflow,
            l_substancesearch,
            l_e2breftypesearch,
            l_dupsearchwf
        from
            gom_lv
        where
                lv_refid = 744
            and lv_numval3 = nvl(
                -- Use provided workflow config
            p_workflow_id,
                -- Or default to current case workflow
            (
                select
                    master_wf_id
                from
                    gom_process_master
                where
                        current_revision = 1
                    and master_id = l_master_id
            ));

    exception
        when others then
            l_threshold := 0;
            l_totalpossiblekwcount := 0;
            l_maxduplicatescount := 0;
            l_substancesearch := null; -- Null = off
            l_e2breftypesearch := null;
            l_dupsearchwf := null;
    end;

    if p_rerun = 0 then 
 
        -------------------------------------------
        -- Check if case is a true duplicate (matches DUPID in existing, non-FU). We use this tag to make the process uniform across different case types (i.e. Devices, ICSR, etc.)
        -------------------------------------------
        l_error := 'Check if case is a true duplicate';
        begin
            select
                max(keyword)
            into l_dupid
            from
                gom_process_master_x_keywords
            where
                    master_id = l_master_id
                and context = l_dup_tag_context
                and nvl(keyword, '-') != '-';

        exception
            when others then
                null; -- No available WWUID
        end;
     
     
        --------------------------------
        -- If the case has a DUP ID then check if we have an existing case with the same ID
        --------------------------------
        l_error := 'Check if the case has the same duplicate ID as an existing record';
        if length(l_dupid) > 0 then
            begin
                select
                    master_id,
                    master_wf_id
                into
                    l_master_parent_id,
                    l_existing_wf_id
                from
                    (
                        select
                            m.master_id,
                            m.master_wf_id
                        from
                                 gom_process_master_x_keywords x
                            join gom_process_master m on m.master_id = x.master_id
                        where
                                m.current_revision = 1
                            and nvl(m.master_deactivated, 0) = 0
                            and context = l_dup_tag_context
                            and keyword = l_dupid
                            and x.master_id != l_master_id -- Do not find the current case!
                            and ( m.master_wf_id = l_dupsearchwf
                                  or ( l_dupsearchwf is null
                                       and m.master_coreprocess = (
                                select
                                    wf_coreprocess
                                from
                                    gom_wf
                                where
                                    wf_id = (
                                        select
                                            master_wf_id
                                        from
                                            gom_process_master
                                        where
                                                master_id = l_master_id
                                            and current_revision = 1
                                    )
                            ) ) )
                            and x.master_id not in 
                    -- Exclude existing cases tagged as Follow-up and duplicates
                             (
                                select
                                    master_id
                                from
                                    gom_process_master_x_keywords
                                where
                                    keyword in ( l_follow_up_tag_value, l_dup_tag_value, l_autofollow_up_tag_value )
                                    and context = 'TAG'
                            )
                        order by
                            x.master_id asc -- Get the earliest record
                    )
                where
                    rownum = 1;

            exception
                when others then
                    null; -- If any exceptions here leave the case for manual processing - i.e. if multiple possible existing cases are found (there should only be one that is not already)
            end;

            if l_master_parent_id is not null then
                l_error := 'Link case to duplicate record';
     
                -- Link the current record as Duplicate
                select
                    count(1)
                into l_existinglink
                from
                    gom_process_master_linked_records
                where
                        master_id = l_master_parent_id
                    and linked_master_id = l_master_id
                    and link_type_id = 2
                    and revision = gom_current_prec_revision(l_master_parent_id);

                if l_existinglink = 0 then
                    insert into gom_process_master_linked_records (
                        master_id,
                        linked_master_id,
                        link_type_id,
                        reason,
                        revision
                    ) values ( l_master_parent_id,
                               l_master_id,
                               2,
                               'Duplicate search',
                               gom_current_prec_revision(l_master_parent_id) );

                end if;

                l_error := 'Tag the record as duplicate';
     
     
                -- Tag the record as Duplicate
                gom_add_keywords(
                    p_master_id  => l_master_id,
                    p_keyword    => l_dup_tag_value,
                    p_context    => 'TAG',
                    p_confidence => 1,
                    p_update     => 1
                );

                gom_add_keywords(
                    p_master_id  => l_master_id,
                    p_keyword    => l_autodup_tag_value,
                    p_context    => 'TAG',
                    p_confidence => 1,
                    p_update     => 1
                );

                gom_update_task_notes(
                    p_instance_id  => p_instance_id,
                    p_flag         => null,
                    p_notes        => 'Duplicate search (auto): Record linked as duplicate to record ID ' || l_master_parent_id,
                    p_pending_jobs => null
                );

                l_completewfstep := 1; -- Auto-duplicate, move ahead (no reason to show result)
            end if;

        end if; 
        -------------------------------------------
        -- Check if case is a FU (matches WWUID in existing, non-FU, non-Duplicate record). 
        -- We use this tag to make the process uniform across different case types (i.e. Devices, ICSR, etc.)
        -------------------------------------------
        l_error := 'Check if the case has a WWUID';
        if l_master_parent_id is null then -- not already linked     

            begin
                with keywords_table as (
                    select
                        keyword
                    from
                        gom_process_master_x_keywords
                    where
                            master_id = l_master_id
                        and context = l_wwuid_tag_context
                        and nvl(keyword, '-') != '-'
                )
                select
                    master_id,
                    master_wf_id,
                    master_orgentity_dest_id,
                    keyword
                into
                    l_master_parent_id,
                    l_existing_wf_id,
                    l_existingrepdestination,
                    l_wwuid
                from
                    (
                        select
                            m.master_id,
                            m.master_wf_id,
                            m.master_orgentity_dest_id,
                            x.keyword
                        from
                                 gom_process_master_x_keywords x
                            join gom_process_master m on m.master_id = x.master_id
                            join keywords_table     kt on kt.keyword = x.keyword
                        where
                                m.current_revision = 1
                            and nvl(m.master_deactivated, 0) = 0
                            and x.context = l_wwuid_tag_context
                            and x.master_id != l_master_id -- Do not find the current case!
                            and x.keyword in (
                                select
                                    *
                                from
                                    keywords_table
                            )
                            and ( m.master_wf_id = l_dupsearchwf
                                  or ( l_dupsearchwf is null
                                       and m.master_coreprocess = (
                                select
                                    wf_coreprocess
                                from
                                    gom_wf
                                where
                                    wf_id = (
                                        select
                                            master_wf_id
                                        from
                                            gom_process_master
                                        where
                                                master_id = l_master_id
                                            and current_revision = 1
                                    )
                            ) ) )
                            and not exists
					-- Exclude existing cases tagged as Follow-up or Duplicate
                             (
                                select
                                    1
                                from
                                    gom_process_master_x_keywords d
                                where
                                    d.keyword in ( l_follow_up_tag_value, l_dup_tag_value, l_autofollow_up_tag_value )
                                    and d.context = 'TAG'
                                    and d.master_id = x.master_id
                            )
                        order by
                            x.master_id asc -- Get the first record received
                    )
                where
                    rownum = 1;

            exception
                when others then
                    null; -- There should never be more than one record which is not FU and with a specific WWUID - if multiple, do nothing > The case will go to manual dup. search
            end;

            l_error := 'WWUID logic ('
                       || l_wwuid
                       || ')';
			-- If the case has a WWUID, then check if we have an existing case with the same ID
            if length(l_wwuid) > 0 then
                l_error := 'Check if the case is FU to an existing case';
				
                    -- Search for c_1_1 and c_1_8_1 in E2B Ref. if WWUIDs did not find a direct FU match (Note: standard ref. search is performed - this is a bit more extended than the WWUID standard keyword based ref. search)
                if
                    l_master_parent_id is null
                    and l_e2breftypesearch is not null
                then
                    begin
                        select
                            master_id,
                            master_wf_id,
                            master_orgentity_dest_id
                        into
                            l_master_parent_id,
                            l_existing_wf_id,
                            l_existingrepdestination
                        from
                            (
                                select
                                    m.master_id,
                                    m.master_wf_id,
                                    m.master_orgentity_dest_id
                                from
                                         gom_process_master m
                                    join gom_e2br3_c         c on c.master_id = m.master_id
                                                          and c.revision = m.revision
                                    left join gom_e2br3_c_1_9_1_r x on x.master_id = m.master_id
                                                                       and x.revision = m.revision
                                                                       and instr(
                                        upper(x.c_1_9_1_r_1),
                                        upper(l_e2breftypesearch)
                                    ) > 0
                                where
                                        m.current_revision = 1
                                    and nvl(m.master_deactivated, 0) = 0
                                    and 1 in (
                                        select
                                            1
                                        from
                                            dual
                                        where
                                            upper(c.c_1_8_1) in -- Standard ref. fields
                                             (
                                                select
                                                    upper(c_1_8_1)
                                                from
                                                    gom_e2br3_c r
                                                where
                                                        r.master_id = l_master_id
                                                    and r.revision = l_revision
                                                union
                                                select
                                                    upper(c_1_1)
                                                from
                                                    gom_e2br3_c r
                                                where
                                                        r.master_id = l_master_id
                                                    and r.revision = l_revision
                                            )
                                        union
                                        select
                                            1
                                        from
                                            dual
                                        where
                                            upper(c.c_1_1) in -- Standard ref. fields
                                             (
                                                select
                                                    upper(c_1_8_1)
                                                from
                                                    gom_e2br3_c r
                                                where
                                                        r.master_id = l_master_id
                                                    and r.revision = l_revision
                                                union
                                                select
                                                    upper(c_1_1)
                                                from
                                                    gom_e2br3_c r
                                                where
                                                        r.master_id = l_master_id
                                                    and r.revision = l_revision
                                            )
                                        union
                                
                                 -- Configurable ref. type search (source is configurable)
                                        select
                                            1
                                        from
                                            dual
                                        where
                                            upper(x.c_1_9_1_r_2) in (
                                                select
                                                    upper(c_1_8_1)
                                                from
                                                    gom_e2br3_c r
                                                where
                                                        r.master_id = l_master_id
                                                    and r.revision = l_revision
                                                union
                                                select
                                                    upper(c_1_1)
                                                from
                                                    gom_e2br3_c r
                                                where
                                                        r.master_id = l_master_id
                                                    and r.revision = l_revision
                                            )
                                        union 
     
                                -- Updated to Ignore case (HLP-6920)
                                        select
                                            1
                                        from
                                            dual
                                        where
                                            upper(c.c_1_1) in (
                                                select
                                                    upper(c_1_9_1_r_2)
                                                from
                                                    gom_e2br3_c_1_9_1_r r
                                                where
                                                        r.master_id = l_master_id
                                                    and r.revision = l_revision
                                                    and instr(
                                                        upper(r.c_1_9_1_r_1),
                                                        upper(l_e2breftypesearch)
                                                    ) > 0
                                            )
                                        union
                                        select
                                            1
                                        from
                                            dual
                                        where
                                            upper(c.c_1_8_1) in (
                                                select
                                                    upper(c_1_9_1_r_2)
                                                from
                                                    gom_e2br3_c_1_9_1_r r
                                                where
                                                        r.master_id = l_master_id
                                                    and r.revision = l_revision
                                                    and instr(
                                                        upper(r.c_1_9_1_r_1),
                                                        upper(l_e2breftypesearch)
                                                    ) > 0
                                            )
                                        union
                                        select
                                            1
                                        from
                                            dual
                                        where
                                            upper(x.c_1_9_1_r_1) in -- Legacy / error Double-check - sometimes E2B have the identifier in the source field  
                                             (
                                                select
                                                    upper(c_1_1)
                                                from
                                                    gom_e2br3_c r
                                                where
                                                        r.master_id = l_master_id
                                                    and r.revision = l_revision
                                                union
                                                select
                                                    upper(c_1_8_1)
                                                from
                                                    gom_e2br3_c r
                                                where
                                                        r.master_id = l_master_id
                                                    and r.revision = l_revision
                                            )
                                    )
                                    and m.master_id != l_master_id -- Do not find the current case!
                                    and ( m.master_wf_id = l_dupsearchwf
                                          or ( l_dupsearchwf is null
                                               and m.master_coreprocess = (
                                        select
                                            wf_coreprocess
                                        from
                                            gom_wf
                                        where
                                            wf_id = (
                                                select
                                                    master_wf_id
                                                from
                                                    gom_process_master
                                                where
                                                        master_id = l_master_id
                                                    and current_revision = 1
                                            )
                                    ) ) )
                                    and m.master_id not in 
                                -- Exclude existing cases tagged as Follow-up or Duplicate
                                     (
                                        select
                                            master_id
                                        from
                                            gom_process_master_x_keywords
                                        where
                                            keyword in ( l_follow_up_tag_value, l_dup_tag_value, l_autofollow_up_tag_value )
                                            and context = 'TAG'
                                    )
                                order by
                                    m.master_id asc -- Get the first record received
                            )
                        where
                            rownum = 1;

                    exception
                        when others then
                            null;
                    end;

                end if;
                    ------------------------
                    -- Auto-tag as FU
                    ------------------------

                if l_master_parent_id is not null then
                    l_error := 'Tag the case as FU to existing case';
                    l_error := 'tagging as fu';
                        -- Tag the record as FU
                    gom_add_keywords(
                        p_master_id  => l_master_id,
                        p_keyword    => l_autofollow_up_tag_value,
                        p_context    => 'TAG',
                        p_confidence => 1,
                        p_update     => 1
                    );

                    l_error := 'update notes';
     
     
                        -- Update the workflow history
                    gom_update_task_notes(
                        p_instance_id  => p_instance_id,
                        p_flag         => null,
                        p_notes        => 'Duplicate search (auto): Record linked as FU to record ID ' || l_master_parent_id,
                        p_pending_jobs => null
                    ); 
     
     
                        -- Link the current record as FU (if not already linked)
                    select
                        count(1)
                    into l_existinglink
                    from
                        gom_process_master_linked_records
                    where
                            master_id = l_master_parent_id
                        and linked_master_id = l_master_id
                        and link_type_id = 3
                        and revision = gom_current_prec_revision(l_master_parent_id);

                    if l_existinglink = 0 then
 
                        -- Upversion the initial / master case
 
                        -- Complete workflows of the current record
                        /*if GOM_WF_CURRENT_TASK_INST_ID(l_master_parent_id) is not null then 
                            GOM_WF_INSTANCE_ALLCOMPLETE(GOM_WF_CURRENT_TASK_INST_ID(l_master_parent_id));
                        end if;*/  -- commented out for CUST-1837
                    /*    -- Start a new revision  -- removed HLP-12698
                        GOM_RESTART_WORKFLOW
                        (p_master_id => l_master_parent_id,
                        p_new_revision => l_existingRecNewRevision
                        );*/

                        insert into gom_process_master_linked_records (
                            master_id,
                            linked_master_id,
                            link_type_id,
                            reason,
                            revision
                        ) values ( l_master_parent_id,
                                   l_master_id,
                                   3,
                                   'Duplicate search',
                                   gom_current_prec_revision(l_master_parent_id) );

                        if l_disablefudetailsh4 = 0 then
                            begin
                                dbms_lob.createtemporary(l_h4_temp, false);
                                dbms_lob.createtemporary(l_h4_note, false);
                                begin
                                    select
                                        h_4
                                    into l_h4_temp
                                    from
                                        gom_e2br3_h
                                    where
                                            master_id = l_master_id
                                        and revision = gom_current_prec_revision(l_master_id)
                                    for update;

                                exception
                                    when no_data_found then
                                        l_h4_temp := null;
                                end;

                                l_h4_note := to_clob(chr(10)
                                                     || 'Follow up to record ' || l_master_parent_id);
                                if l_h4_temp is null then
                                    l_h4_temp := l_h4_note;
                                else
                                    dbms_lob.append(l_h4_temp, l_h4_note);
                                end if;

                                update gom_e2br3_h
                                set
                                    h_4 = l_h4_temp
                                where
                                        master_id = l_master_id
                                    and revision = gom_current_prec_revision(l_master_id);
                            
                                /* Disabled as part of HLP-5482: Linked reports are for linking interconnected cases (i.e. parent/child) acc. to EMA rules - not for linking follow-ups to a case
                                insert into GOM_E2BR3_C_1_10_R
                                (MASTER_ID, C_1_10_R, REVISION)
                                select l_master_id , master_title, GOM_CURRENT_PREC_REVISION(l_master_id) from gom_process_master 
                                where master_id = l_master_parent_id and current_revision = 1 and master_coreprocess =  1;
                                */
                                begin
                                    select
                                        h_4
                                    into l_h4_temp
                                    from
                                        gom_e2br3_h
                                    where
                                            master_id = l_master_parent_id
                                        and revision = gom_current_prec_revision(l_master_parent_id)
                                    for update;

                                exception
                                    when no_data_found then
                                        l_h4_temp := null;
                                end;

                                l_h4_note := to_clob(chr(10)
                                                     || l_master_id || ' is a follow up to this record');
                                if l_h4_temp is null then
                                    l_h4_temp := l_h4_note;
                                else
                                    dbms_lob.append(l_h4_temp, l_h4_note);
                                end if;

                                update gom_e2br3_h
                                set
                                    h_4 = l_h4_temp
                                where
                                        master_id = l_master_parent_id
                                    and revision = gom_current_prec_revision(l_master_parent_id);

                            end;

                        end if;

                    end if;

                end if; -- No matching WWUID
            end if;

        end if;

        l_error := 'Threshold-based duplicate search';
    end if; -- End  then condition f p_rerun = 0
 
    
    ---------------------------------------------
    -- Normal, threshold-based duplicate search only run if case is not a true duplicate
    ---------------------------------------------
    if
        l_threshold is not null
        and l_master_parent_id is null
    then
        if l_totalpossiblekwcount > 0 then
            l_error := 'Cleanup duplicate search table';
            delete from gom_duplicate_search_results
            where
                fu_master_id = l_master_id;

            l_error := 'Add search result';
            insert into gom_duplicate_search_results (
                percentage,
                master_id,
                workflow,
                master_title,
                orgentity,
                master_orgentity_id,
                master_coreprocess,
                territory,
                type,
                keywords,
                fu_master_id,
                workflow_id,
                updated
            )
                select /*+ PARALLEL(8) */

                    case
                        when x.percentage > 100 then
                            100
                        else
                            x.percentage
                    end     percentage,
                    x.master_id,
                    (
                        select
                            nvl((
                                select
                                    wf_task_name
                                from
                                    gom_wf_tasks
                                where
                                    wf_task_id = gom_wf_current_task_id(x.master_id)
                            ),
                                'Completed') status
                        from
                            gom_process_master
                        where
                                master_id = x.master_id
                            and current_revision = 1
                    )
                    || ' ('
                    || (
                        select
                            wf_name
                        from
                            gom_wf
                        where
                            wf_id = x.master_wf_id
                    )
                    || ')'  workflow,
                    x.master_title
                    || ' (Rev. '
                    || to_char((
                        select
                            m.revision
                        from
                            gom_process_master m
                        where
                                m.master_id = x.master_id
                            and m.current_revision = 1
                    ))
                    || ')',
                    (
                        select
                            master_title
                        from
                            gom_process_master
                        where
                                master_coreprocess = 2
                            and master_id = x.master_orgentity_id
                            and current_revision = 1
                    )       orgentity,
                    x.master_orgentity_id,
                    x.master_coreprocess,
                    x.territory,
                    x.type,
							-- 'Total (max.) keywords: ' ||  6  || '. Match score: ' || sum(to_number(nvl(existingRecKeywords.score, 0))
                            -- Show all matching keywords - also keywords that are not counting in the score - only exclude generic  keywords like TAGS and CLASSIFICATIONS
                    'Matching keywords: '
                    || (
                        select
                            listagg(incoming.context
                                    || ': '
                                    || incoming.keyword
                                    || ' ('
                                    || incoming.score
                                    || ')', ', ' on overflow truncate with count) within group(
                            order by
                                incoming.score desc
                            )
                        from
                                 gom_process_master_x_keywords existing
                            join gom_process_master_x_keywords incoming on incoming.keyword = existing.keyword
                                                                           and incoming.context = existing.context
                        where
                                existing.master_id = x.master_id
                            and incoming.master_id = l_master_id
                            and existing.context not in ( 'TAG', 'CLASSIFICATION' )
                    )
                    ||
                    case
                        when nvl(l_substancesearch, 0) = 0 then
                                ' [Substance search disabled]'
                        else
                            (
                                    select
                                        ' Matching substance groups: '
                                        || listagg(sg.master_title
                                                   || ' ('
                                                   || l_substancesearch
                                                   || ')', ', ' on overflow truncate '...')
                                    from
                                        (
                                            select distinct
                                                sgm.master_title
                                            from 
                                            /* Target case */
                                                     gom_process_master gm
                                                join gom_e2br3_g_k                 p on p.master_id = gm.master_id
                                                                        and p.g_k_1 in ( 1, 3 ) -- Susp. / interact.
                                                join map_reported_term             m on m.map_reported_term_id = p.map_reported_term_id -- Prod. map
                                                join mpd_pi_link_mp                l on l.mpd_pi_id = m.mpd_pi_id
                                                join mpd_mp mp
                                                join gom_process_master            mpm on mpm.master_id = mp.master_id
                                                                               and mpm.revision = mp.revision
                                                                               and mpm.current_revision = 1
                                                                               and mpm.master_deactivated = 0 on mp.mpd_mp_id = l.mpd_mp_id
                                                join mpd_mp_pp                     pp on pp.mpd_mp_id = mp.mpd_mp_id
                                                join mpd_mp_pp_ing                 ing on ing.mpd_mp_pp_id = pp.mpd_mp_pp_id
                                                join mpd_substance                 s on s.mpd_substance_id = ing.mpd_substance_id
                                                join mpd_substance_group_substance sgs on sgs.mpd_substance_id = s.mpd_substance_id
                                                join mpd_substance_group           sg on sg.mpd_substance_group_id = sgs.mpd_substance_group_id
                                                join gom_process_master            sgm on sgm.master_id = sg.master_id
                                                                               and sgm.revision = sg.revision
                                                                               and sgm.master_deactivated = 0
                                            where
                                                    gm.current_revision = 1
                                                and gm.master_id = x.master_id
                                                and x.revision = gm.revision
                                                and s.mpd_substance_id in (
                                                
                                                /* Current case */
                                                    select distinct
                                                        s.mpd_substance_id
                                                    from
                                                             gom_e2br3_g_k p
                                                        join map_reported_term             m on m.map_reported_term_id = p.map_reported_term_id -- Prod. map
                                                        join mpd_pi_link_mp                l on l.mpd_pi_id = m.mpd_pi_id
                                                        join mpd_mp mp
                                                        join gom_process_master            mpm on mpm.master_id = mp.master_id
                                                                                       and mpm.revision = mp.revision
                                                                                       and mpm.current_revision = 1
                                                                                       and mpm.master_deactivated = 0 on mp.mpd_mp_id = l.mpd_mp_id
                                                        join mpd_mp_pp                     pp on pp.mpd_mp_id = mp.mpd_mp_id
                                                        join mpd_mp_pp_ing                 ing on ing.mpd_mp_pp_id = pp.mpd_mp_pp_id
                                                        join mpd_substance                 s on s.mpd_substance_id = ing.mpd_substance_id
                                                        join mpd_substance_group_substance sgs on sgs.mpd_substance_id = s.mpd_substance_id
                                                        join mpd_substance_group           sg on sg.mpd_substance_group_id = sgs.mpd_substance_group_id
                                                        join gom_process_master            sgm on sgm.master_id = sg.master_id
                                                                                       and sgm.revision = sg.revision
                                                                                       and sgm.master_deactivated = 0
                                                    where
                                                            p.master_id = l_master_id
                                                        and p.revision = l_revision
                                                        and p.g_k_1 in ( 1, 3 ) -- Susp. / interact.
                                                )
                                        ) sg
                                )
                    end
                    as matches,
                    l_master_id,
                    x.master_wf_id,
                    current_timestamp
                from
                    (
                        select
                            percentage,
                            master_id,
                            revision,
                            master_title,
                            master_orgentity_id,
                            master_coreprocess,
                            territory,
                            type,
                            l_master_id,
                            master_wf_id
                        from
                            (
                                select
                                    case
                                        when l_totalpossiblekwcount = 0 then
                                            0
                                        else
                                            round(((sum(to_number(nvl(incomingreckeywords.score, 0)))) /(l_totalpossiblekwcount)) * 100
                                            ,
                                                  0)
                                    end percentage,
                                    main.master_id,
                                    main.master_wf_id,
                                    main.master_title,
                                    main.master_orgentity_id,
                                    main.master_coreprocess,
                                    main.territory,
                                    main.type,
                                    main.revision
                                from
                                         (
                                        select
 
                            /* Fields */
                                            existingrecs.master_id,
                                            existingrecs.master_title,
                                            existingrecs.revision,
                                            existingrecs.master_wf_id,
                                            existingrecs.master_orgentity_id,
                                            existingrecs.master_coreprocess,
                                            null territory, -- Currently, we do not pull out the territory
                                            (
                                                select
                                                    type
                                                from
                                                    view_master_types
                                                where
                                                    type_id = existingrecs.master_type
                                            )    type
                            /* Tables */
                                        from
                                            gom_process_master newrec
                                            left join gom_process_master existingrecs            
                             -- Date criteria, currently not used. To be parameterized                    
                             --left join gom_e2br3_c c 
                                --on existingRecs.master_id = c.master_id and existingRecs.revision = c.revision 
                                             on existingrecs.master_coreprocess = l_master_core_process_id
                                                                                         and nvl(existingrecs.master_deactivated, 0) = 0
                                                                                         and ( existingrecs.master_wf_id = l_dupsearchwf
                                                                                               or ( l_dupsearchwf is null
                                                                                                    and newrec.master_coreprocess = (
                                                select
                                                    wf_coreprocess
                                                from
                                                    gom_wf
                                                where
                                                    wf_id = (
                                                        select
                                                            master_wf_id
                                                        from
                                                            gom_process_master
                                                        where
                                                                master_id = l_master_id
                                                            and current_revision = 1
                                                    )
                                            ) ) )
                                                                                         and existingrecs.current_revision = 1
                                        where
                                                newrec.master_id = l_master_id
                                            and newrec.current_revision = 1
                                            and nvl(newrec.master_deactivated, 0) = 0
                                            and existingrecs.master_id <> l_master_id -- Do not include the target record itself in the dup search result
                                            and existingrecs.master_id not in (
                                                select
                                                    master_id
                                                from
                                                    gom_process_master_x_keywords
                                                where
                                                        keyword = 'Follow-up'
                                                    and context = 'TAG'
                                            ) -- Do not include records marked as FU
                                            and existingrecs.master_id not in (
                                                select
                                                    master_id
                                                from
                                                    gom_process_master_linked_records x
                                                where
                                                    linked_master_id = newrec.master_id
                                            ) -- Not already linked to the record as FU / Dup.
                                                        
                            
                            -- Date criteria, currently not used. To be parameterized
                            -- and nvl(to_date(rpad(c.c_1_5,14, '0'), 'yyyymmddhh24miss'), sysdate) >= sysdate - 1*365
                                    ) main
                                    join (
                                        select
                                            upper(keyword) keyword,
                                            context,
                                            key.master_id,
                                            nvl(score, 1)  score
                                        from
                                            gom_process_master_x_keywords key
                                        where
                                            context not in ( 'TAG', l_dup_tag_context )
                                            and nvl(score, 0) != 0
                                        union 
                                /* Substance based search - adds the score "1" if a suspect product substance matches and existing case (requires switch to be activated) */
                                        select
                                            'Match'           keyword,
                                            'SubstanceSearch' context,
                                            s.master_id,
                                            nvl(l_substancesearch, 0)
                                        from
                                            gom_process_master s
                                        where
                                                nvl(l_substancesearch, 0) > 0
                                            and s.current_revision = 1
                                            and nvl(s.master_deactivated, 0) = 0
                                            and s.master_coreprocess = l_master_core_process_id
                                            and s.master_wf_id = nvl(l_dupsearchwf, s.master_wf_id)
                                            and exists (
                                                select
                                                    1
                                                from
                                                         gom_e2br3_g_k gk
                                                    join gom_e2br3_g_k_2_3_r sub on sub.product_id = gk.id
                                                where
                                                        nvl(l_substancesearch, 0) > 0
                                                    and gk.g_k_1 in ( 1, 3 ) /* suspect/interacting */
                                                    and sub.g_k_2_3_r_1 in (
                                                        select
                                                            new_sub.g_k_2_3_r_1
                                                        from
                                                                 gom_e2br3_g_k new_gk
                                                            join gom_e2br3_g_k_2_3_r new_sub on new_sub.product_id = new_gk.id
                                                                                                and nvl(l_substancesearch, 0) > 0
                                                        where
                                                                new_gk.master_id = l_master_id
                                                            and new_gk.revision = l_revision
                                                            and new_gk.g_k_1 in ( 1, 3 ) /*suspect OR Interacting */
                                                    )
                                                    and gk.master_id = s.master_id
                                                    and gk.revision = s.revision
                                            )
                            
                            
                                -- Disabled temporarily while debugging in other environments where this does not work. Please leave code PSP 10-11-2023    
                                /* Substance based search - adds the score "1" if a suspect product substance matches 
                                and existing case (requires switch to be activated in the duplicate search configuration) */
                                
                                /*select 'Match' keyword, 'SubstanceSearch' context, s.master_id, 1 score 
                                from gom_process_master s 
                                where 
 
                                l_substanceSearch = 1 and
                                s.current_revision = 1 and 
                                nvl(s.master_deactivated, 0) = 0
 
                                and s.master_coreprocess = l_master_core_process_id
                                and s.master_wf_id = nvl(l_DupSearchWF, s.master_wf_id)
                                and 
                                exists (
                                            (select 1 from 
                                                    -- Target cases (possible duplicates)
                                                    gom_e2br3_g_k p
                                                    join map_reported_term m on m.map_reported_term_id = p.map_reported_term_id -- Prod. map
                                                    join mpd_pi_link_mp l on l.mpd_pi_id = m.mpd_pi_id
                                                    join mpd_mp mp 
                                                    join gom_process_master mpm on mpm.master_id = mp.master_id and mpm.revision = mp.revision
                                                    and mpm.current_revision = 1 and mpm.master_deactivated = 0
                                                    on mp.mpd_mp_id = l.mpd_mp_id
                                                    join mpd_mp_pp pp on pp.mpd_mp_id = mp.mpd_mp_id
                                                    join mpd_mp_pp_ing ing on ing.mpd_mp_pp_id = pp.mpd_mp_pp_id
                                                    join mpd_substance su on su.mpd_substance_id = ing.mpd_substance_id 
                                                    where p.master_id = s.master_id and p.revision = s.revision and p.g_k_1 in (1, 3) -- Susp. / interact.
                                                    and su.mpd_substance_id in (                                                        
                                                        -- Current case 
                                                        select distinct s.mpd_substance_id from 
                                                        gom_e2br3_g_k p 
                                                        join map_reported_term m on m.map_reported_term_id = p.map_reported_term_id -- Prod. map
                                                        join mpd_pi_link_mp l on l.mpd_pi_id = m.mpd_pi_id
                                                        join mpd_mp mp 
                                                        join gom_process_master mpm on mpm.master_id = mp.master_id and mpm.revision = mp.revision
                                                        and mpm.current_revision = 1 and mpm.master_deactivated = 0
                                                        on mp.mpd_mp_id = l.mpd_mp_id
                                                        join mpd_mp_pp pp on pp.mpd_mp_id = mp.mpd_mp_id
                                                        join mpd_mp_pp_ing ing on ing.mpd_mp_pp_id = pp.mpd_mp_pp_id
                                                        join mpd_substance s on s.mpd_substance_id = ing.mpd_substance_id 
                                                        where p.master_id = l_master_id and p.revision = l_revision
                                                        and p.g_k_1 in (1, 3) -- Susp. / interact.                                                        
                                                    )
                                            )
                                    )
                                */
                                        order by
                                            score desc
                                    ) existingreckeywords on main.master_id = existingreckeywords.master_id
                                    join (
                                        select
                                            upper(x.keyword) keyword,
                                            x.context,
                                            x.master_id,
                                            nvl(x.score, 1)  score
                                        from
                                            gom_process_master_x_keywords x
                                        where
                                            x.context not in ( 'TAG', l_dup_tag_context )
                                            and nvl(x.keyword, '-') != '-' 
                                /* Use manually selected keywords only (selected on page 80) */
                                            and ( nvl(p_limittokeywords, '-') = '-'
                                                  or x.context in (
                                                select
                                                    regexp_substr(p_limittokeywords, '[^:]+', 1, level)
                                                from
                                                    dual
                                                connect by
                                                    regexp_substr(p_limittokeywords, '[^:]+', 1, level) is not null
                                            ) )
                                            and x.master_id = l_master_id
 
 
 
                                /* Dummy keyword used in Substance based search */
                                        union
                                        select
                                            'Match'           as keyword,
                                            'SubstanceSearch' as context,
                                            l_master_id       as master_id,
                                            1                 score
                                        from
                                            dual
                                        order by
                                            score desc
                                    ) incomingreckeywords /* here, we explicitly do not want to include blank keywords - they should count as mismatches */
                                    on ( ( incomingreckeywords.keyword = existingreckeywords.keyword
                                                                 and incomingreckeywords.context = existingreckeywords.context
                                                                 and incomingreckeywords.score >= existingreckeywords.score ) )
                                                             and incomingreckeywords.master_id != existingreckeywords.master_id
                                group by
                                    main.master_id,
                                    main.revision,
                                    main.master_title,
                                    main.master_orgentity_id,
                                    main.master_coreprocess,
                                    main.territory,
                                    main.type,
                                    main.master_wf_id
                            )
                        order by
                            percentage desc nulls last,
                            master_id desc
                    ) x
                where
                        rownum <= l_maxduplicatescount
                    and percentage > 0; /* Do not show zero-matching cases */
            begin
                select
                    nvl(
                        max(percentage),
                        0
                    )
                into l_bestpct
                from
                    gom_duplicate_search_results
                where
                    fu_master_id = l_master_id;

            exception
                when others then
                    l_bestpct := 0;
            end;
 
 
                -- Store the dup. search result
            if l_generatehtmlresult = 1 then
                begin
                    gom_print_template(
                        p_process_record_id        => l_master_id,
                        p_process_record_revision  => l_revision,
                        p_template_id              => l_generatehtmlresulttemplate,
                        p_format                   => null, -- HTML TEMPLATES ARE PRINTED AS PDF 
                        p_download_locally         => 0,
                        p_run_backend              => 1,
                        p_template_blob            => null,
                        p_placeholder_saved_ir     => null,
                        p_filename                 => null,
                        p_workingfolder            => null,
                        p_is_letter                => 0,
                        p_included_parameters_list => null,
                        p_is_html                  => 1
                    );

                exception
                    when others then
                        gom_write_log('GOM_ICSR_DUPLICATE_SEARCH - Unable to attach duplicate search result for case ' || l_master_id
                        );
                end;
            end if;

        else -- No duplicates
            gom_update_task_notes(
                p_instance_id  => p_instance_id,
                p_flag         => null,
                p_notes        => 'Duplicate search (auto): No keywords to evaluate',
                p_pending_jobs => null
            );
        end if;
    else
        gom_update_task_notes(
            p_instance_id  => p_instance_id,
            p_flag         => null,
            p_notes        => 'Duplicate search (auto): No threshold defined for duplicate search',
            p_pending_jobs => null
        );
    end if;

    if p_rerun = 0 then 
 
        ------------------------------------
        -- Auto-merge (if applicable)
        ------------------------------------        
     
     
        -- First, re-evaluate keywords (this part is heavily dependent on the auto-merge keyword, which might have changed due to FU linking made above)
        gom_execute_tags(l_master_id,
                         gom_wf_current_task_id(l_master_id));
     
     
     
     
        -- Check if auto-merge tag is available
        begin
            select
                count(1)
            into l_automerge
            from
                gom_process_master_x_keywords
            where
                    master_id = l_master_id
                and keyword = l_automerge_tag_value
                and context = 'TAG';

        exception
            when others then
                l_automerge := 0;
        end;      
     
     
        -- Check if sender of the incoming case is identical to the sender of the existing case OR if it is a device case - if not, skip auto-processing
        if
            l_master_parent_id is not null
            and ( (
                nvl(l_existingrepdestination, 0) = nvl(l_incomingrepdestination, -1)
                and l_dupsearchskipsamesender = 0
            )
                -- Device logic 
            or l_automerge > 0 )
        then
            l_error := 'Auto-merge > Complete new record step';
            l_completewfstep := 1; -- When auto-merging move ahead (unless duplicates are also found - checked later)
            
            -- Complete all other pending FUs for the same intial record
            for otherfus in (
                select
                    gom_wf_current_task_inst_id(m.master_id) instance_id,
                    m.master_id,
                    master_wf_id
                from
                         gom_process_master_x_keywords x
                    join gom_process_master m on m.master_id = x.master_id
                where
                        m.current_revision = 1
                    and nvl(m.master_deactivated, 0) = 0
                    and context = l_wwuid_tag_context
                    and keyword = l_wwuid -- Same WWUID
                    and x.master_id != l_master_id -- Do not find the current case!
                    and x.master_id != l_master_parent_id
                    and nvl(m.master_workflow_complete, 0) = 0 -- Do not include the initial case
                    and not exists (
                        select
                            1
                        from
                            gom_process_master_x_keywords
                        where
                                master_id = l_master_id
                            and keyword = l_possibledupvalue
                    )
            ) loop
                if otherfus.instance_id is not null then
                    select
                        count(1)
                    into l_existinglink
                    from
                        gom_process_master_linked_records
                    where
                            master_id = l_master_parent_id
                        and linked_master_id = otherfus.master_id
                        and link_type_id = 2
                        and revision = gom_current_prec_revision(l_master_parent_id);

                    if l_existinglink = 0 then
                        insert into gom_process_master_linked_records (
                            master_id,
                            linked_master_id,
                            link_type_id,
                            reason,
                            revision
                        ) values ( l_master_parent_id,
                                   otherfus.master_id,
                                   2,
                                   'Auto-linked as later FU is received',
                                   gom_current_prec_revision(l_master_parent_id) );

                    end if;
                    
                    

                    --Close the FU record and move it to the WF defined in the LV_REFID 100129, if no WF is defined, close the record and leave it in current wf
                    gom_update_task_notes(
                        p_instance_id  => otherfus.instance_id,
                        p_flag         => null,
                        p_notes        => 'Auto-Closed as a later FU case is received (New case: '
                                   || l_master_id
                                   || ')',
                        p_pending_jobs => null
                    );

                    gom_wf_instance_allcomplete(instance_id => otherfus.instance_id);
                    update gom_process_master
                    set
                        master_wf_id = nvl((
                            select
                                lv_numval4
                            from
                                gom_lv
                            where
                                    lv_refid = 100129
                                and lv_numval2 = otherfus.master_wf_id
                        ), otherfus.master_wf_id)
                    where
                            master_id = otherfus.master_id
                        and current_revision = 1;

                end if;
            end loop;                    
     
     
            ------------------------------
            -- FU logic for E2B's only - including nullifications
            ------------------------------
            l_error := 'Auto-merge > Completing workflow on the existing record..';
     
     
            -- Complete the workflow on the existing record
            if gom_wf_current_task_inst_id(l_master_parent_id) is not null then
                gom_wf_instance_allcomplete(instance_id => gom_wf_current_task_inst_id(l_master_parent_id));
            end if;

            l_error := 'Auto-merge > Start new revision (clone). Master ID: '
                       || l_master_id
                       || '. new Master ID (parent): '
                       || l_master_parent_id;
     
     
     
            -- Clone the record into the existing record as a NEW revision
            l_existingrecnewrevision := gom_new_proc_rec_revision(
                p_process_record_id     => l_master_id,
                p_new_process_record_id => l_master_parent_id,
                p_productandeventmode   => 0
            );
            
            --Set the dest_id of the FU record CUST-709
            update gom_process_master
            set
                master_orgentity_dest_id = (
                    select
                        master_orgentity_dest_id
                    from
                        gom_process_master
                    where
                            master_id = l_master_id
                        and current_revision = 1
                )
            where
                    master_id = l_master_parent_id
                and revision = l_existingrecnewrevision;
     
     
    		-- Restore original c.1.4, c.1.1 and c.1.8.1 values. 
            begin
                update gom_e2br3_c c
                set
                    c.c_1_4 = nvl((
                        select
                            prev.c_1_4
                        from
                            gom_e2br3_c prev
                        where
                                prev.master_id = c.master_id
                            and prev.revision = c.revision - 1
                    ), c.c_1_4),
     
                /*  HLP-6920 */
                    c.c_1_8_2 = nvl((
                        select
                            prev.c_1_8_2
                        from
                            gom_e2br3_c prev
                        where
                                prev.master_id = c.master_id
                            and prev.revision = c.revision - 1
                    ), c.c_1_8_2),
                    c.c_1_8_1 = nvl((
                        select
                            prev.c_1_8_1
                        from
                            gom_e2br3_c prev
                        where
                                prev.master_id = c.master_id
                            and prev.revision = c.revision - 1
                    ), c.c_1_8_1),
                    c.c_1_1 = nvl((
                        select
                            prev.c_1_1
                        from
                            gom_e2br3_c prev
                        where
                                prev.master_id = c.master_id
                            and prev.revision = c.revision - 1
                    ), c.c_1_1)
                where
                        c.master_id = l_master_parent_id
                    and c.revision = gom_current_prec_revision(l_master_parent_id);        
     
                /* HLP-8165 */
                update gom_process_master c
                set
                    c.master_title = nvl((
                        select
                            prev.master_title
                        from
                            gom_process_master prev
                        where
                                prev.master_id = c.master_id
                            and prev.revision = c.revision - 1
                    ), c.master_title)
                where
                        c.master_id = l_master_parent_id
                    and c.revision = gom_current_prec_revision(l_master_parent_id);

            exception
                when others then
                    null; -- ignore update if we cannot find a previous version.
            end;

            begin
     
                -- Sync. references
 
                -- ### NOTE: BE CAREFULL WITH CHANGES - AND REVIEW IMPACT ON SIMILAR LOGIC IN THE DUPLICATE SEARCH PROCEDURE AND PAGE 126 ###

                begin
                    gom_icsr_sync_case_references(
                        p_parent_master_id         => l_master_parent_id,
                        p_fu_master_id             => l_master_id,
                        p_restore_prev_master_refs => 1,
                        p_mergemode                => 1,
                        p_userorgassource          => 1
                    );

                end;
            end;              
     
            -- Copy attachments
            gom_copy_s3_files_to_record(
                p_master_id        => l_master_id,
                p_target_master_id => l_master_parent_id
            );
            l_error := 'Auto-merge > Start existing rec. workflow';
     
     
            -- Fetch the task id where the workflow should restart.
            begin
                select
                    lv_numval3
                into l_restart_workflow_task_id
                from
                    gom_lv
                where
                        lv_refid = 100129
                    and lv_numval2 = l_existing_wf_id;

            exception
                when no_data_found then
                    l_restart_workflow_task_id := gom_get_first_wf_task_id(l_existing_wf_id);
            end;
     
     
            -- Start the workflow
            gom_wf_new_task_instance(
                task_id                => l_restart_workflow_task_id,
                processrecord_id       => l_master_parent_id,
                processrecord_revision => l_existingrecnewrevision
            );  
     
            -- Update the workflow history
            gom_update_task_notes(
                p_instance_id  => gom_wf_current_task_inst_id(l_master_parent_id),
                p_flag         => null,
                p_notes        => 'Case upversioned with automatic follow-up from Record ID ' || l_master_id,
                p_pending_jobs => null
            ); 
     
            -- Note: Do NOT complete the FU workflow just yet - duplicates i.e. results in the case to stop, so the completion decision is made at the end of the procedure.
            /*GK during MHRA Update merge: MHRA had this part of the code as well, so I'm backporting it while putting it inside of the comment since the above note from HALODEV specifically sais NOT to complete the FU workflow just yet
            -- Close the FU record and move it to the ejection WF
            GOM_WF_INSTANCE_ALLCOMPLETE(instance_id =>GOM_WF_CURRENT_TASK_INST_ID(l_master_id)); 
            UPDATE GOM_PROCESS_MASTER set master_wf_id = (select nvl(lv_numval4,(select master_wf_id from gom_process_master where master_id = l_master_id and current_revision = 1))  from gom_lv where lv_refid = 100129 and lv_numval2 = (select master_wf_id from gom_process_master where master_id = l_master_id and current_revision = 1)) where master_id = l_master_id and current_revision = 1;
            */
        elsif l_master_parent_id is not null then
            gom_update_task_notes(
                p_instance_id  => gom_wf_current_task_inst_id(l_master_id),
                p_flag         => 1,
                p_notes        => 'Auto-merging not applicable - please process FU data manually)',
                p_pending_jobs => null
            );
        end if; 
        ---------------------------------------------------------
        -- End auto-merge
        ---------------------------------------------------------
     
        -- Add incoming c.1.1 and c.1.8.1 to the master case source identifiers - if not already added or identical to c.1.1 / c.1.8.1 of the master case
        -- The type of link added is either linked reports or source identifiers (based on the Record link type code list config)
        
        -- ### NOTE: BE CAREFULL WITH CHANGES - AND REVIEW IMPACT ON SIMILAR LOGIC IN THE DUPLICATE SEARCH PROCEDURE AND PAGE 126 ###

        if l_master_parent_id is not null then
            begin
                gom_icsr_sync_case_references(
                    p_parent_master_id         => l_master_parent_id,
                    p_fu_master_id             => l_master_id,
                    p_restore_prev_master_refs => 0 /* restore done in auto-merging section, do not override the syncing - controlled by codelist */
                );
            end;
        end if;
 
        -- Set duplicate search flags and notes
        if l_bestpct >= l_threshold then
            gom_add_keywords(
                p_master_id => l_master_id,
                p_keyword   => l_possibledupvalue,
                p_context   => 'TAG',
                p_update    => 1
            );

            gom_update_task_notes(
                p_instance_id  => p_instance_id,
                p_flag         => 1,
                p_notes        => 'Duplicate search: Potential duplicates found (Threshold: '
                           || l_threshold
                           || '. Best score: '
                           || l_bestpct
                           || '% of '
                           || l_totalpossiblekwcount
                           || ' keywords matched)',
                p_pending_jobs => null
            );

        elsif l_master_parent_id is null then
            gom_update_task_notes(
                p_instance_id  => p_instance_id,
                p_flag         => 1,
                p_notes        => 'Duplicate search: Completed successfully and no duplicates found within threshold ('
                           || l_threshold
                           || '). Best score: '
                           || l_bestpct
                           || '% of '
                           || l_totalpossiblekwcount
                           || ' keywords matched)',
                p_pending_jobs => null
            );
        end if;
     
     
        -- If always complete mode switch set > move ahead
        if nvl(l_alwayscompleteworkflow, 0) = 1 then
            gom_complete_wf_step_bot(p_instance_id); 
     
     
        -- if duplicates > stop
        elsif l_bestpct >= l_threshold then
            return; -- Just return - we have duplicates and flag is already set in the task history
     
     
        -- if auto-merge or auto-dup > Move ahead
        elsif l_completewfstep = 1 then
            gom_complete_wf_step_bot(p_instance_id);
            update gom_process_master
            set
                master_wf_id = (
                    select
                        nvl(lv_numval4,(
                            select
                                master_wf_id
                            from
                                gom_process_master
                            where
                                    master_id = l_master_id
                                and current_revision = 1
                        ))
                    from
                        gom_lv
                    where
                            lv_refid = 100129
                        and lv_numval2 = (
                            select
                                master_wf_id
                            from
                                gom_process_master
                            where
                                    master_id = l_master_id
                                and current_revision = 1
                        )
                )
            where
                    master_id = l_master_id
                and current_revision = 1;

        elsif l_master_parent_id is null then 
            -- No parent and no duplicates > move ahead
            gom_complete_wf_step_bot(p_instance_id);
        end if;

    end if; -- End the p_rerun = 0 condition

    return;
exception
    when others then
        gom_write_log('ERROR: GOM_ICSR_DUPLICATE_SEARCH - Error processing record '
                      || l_master_id
                      || ' '
                      || sqlerrm
                      || ' ' || dbms_utility.format_error_backtrace);

        gom_update_task_notes(
            p_instance_id  => p_instance_id,
            p_flag         => 1,
            p_notes        => 'Duplicate search failed: ' || l_error,
            p_pending_jobs => null
        );

end;
/

