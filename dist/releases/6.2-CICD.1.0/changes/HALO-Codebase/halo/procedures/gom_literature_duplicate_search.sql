-- liquibase formatted sql
-- changeset HALO:1764246494946 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_literature_duplicate_search.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_literature_duplicate_search.sql:null:4bea0bc2a32320ac61228d77ea5ac897cf9122a2:create

create or replace procedure halo.gom_literature_duplicate_search (
    p_instance_id     number,
    p_rerun           number default 0,
    p_workflow_id     number default null,
    p_limittokeywords varchar2 default null
) is 
------------------------------------------------ 
-- Purpose:            Performs duplicate search and either flags the record for manual processing - or forwards to next step (according to threathold System configuration > ICSR Duplicate search > Limit)
-- Input/Output:       p_instance_id: The ID of the workflow task instance triggering the update. If a true FU is found (using WWUID keywords) the case is automatically tagged as Follow-up and added as child to the Intial record
--                     p_rerun: If 1, then only refresh the duplicate search result. No other logic triggered. 

-- Changes:            1.0, 2024-11-12 Created (Amit Kumar)
------------------------------------------------  

    l_master_id                  number := gom_get_instance_master_id(p_instance_id);
    l_master_core_process_id     number;
    l_revision                   number := gom_current_prec_revision(l_master_id);
    l_bestpct                    number := 0;
    l_error                      clob;
    l_threshold                  number;
    l_maxduplicatescount         number;
    l_follow_up_tag_value        varchar2(20) := 'Follow up';
    l_autofollow_up_tag_value    varchar2(20) := 'Automated Follow up'; -- Applied if case is automatically tag as FU
    l_possibledupvalue           varchar2(100) := 'Possible duplicates';
    l_generatehtmlresult         number := 0;
    l_generatehtmlresulttemplate number := 0;
    l_completewfstep             number := 0; -- Used to know if we should complete the workflow when processing is done

    l_dup_tag_value              varchar2(20) := 'Duplicate';
    l_autodup_tag_value          varchar2(20) := 'Automatic Duplicate';
    l_dup_tag_context            varchar2(20) := 'DUP-SEARCH-ID'; -- Define the criteria for the keyword in the "Validations and keywords" codelist (based on customer configuration)
    l_master_parent_id           number;
    l_dupid                      varchar2(500);
    l_existinglink               number;
    l_existing_wf_id             number;
    l_existingrepdestination     number; -- Used for comparison of senders (HALO rep. destinations hold the sender!)
    l_incomingrepdestination     number;
    l_totalpossiblekwcount       number;
    l_alwayscompleteworkflow     number := 0;
    l_substancesearch            number := null;
    l_e2breftypesearch           gom_lv.lv_charval1%type := null;
    l_dupsearchwf                number := null;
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

        l_error := 'Threshold-based duplicate search';
    end if; -- End  then condition f p_rerun = 0

    ---------------------------------------------
    -- Normal, threshold-based duplicate search only run if case is not a true duplicate
    ---------------------------------------------
    if l_threshold is not null then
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
                select
                    case
                        when x.percentage > 100 then
                            100
                        else
                            x.percentage
                    end               percentage,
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
                    || ')'            workflow,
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
                    || ')'            master_title,
                    (
                        select
                            master_title
                        from
                            gom_process_master
                        where
                                master_coreprocess = 2
                            and master_id = x.master_orgentity_id
                            and current_revision = 1
                    )                 orgentity,
                    x.master_orgentity_id,
                    x.master_coreprocess,
                    x.territory,
                    x.type,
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
                    )                 as keywords,
                    l_master_id       fu_master_id,
                    x.master_wf_id    workflow_id,
                    current_timestamp updated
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
                                            nvl(score, 0)  score
                                        from
                                            gom_process_master_x_keywords key
                                        where
                                            context not in ( 'TAG', l_dup_tag_context )
                                        order by
                                            score desc
                                    ) existingreckeywords on main.master_id = existingreckeywords.master_id
                                    join (
                                        select
                                            upper(x.keyword) keyword,
                                            x.context,
                                            x.master_id,
                                            nvl(x.score, 0)  score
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
                        gom_write_log('GOM_LITERATURE_DUPLICATE_SEARCH - Unable to attach duplicate search result for case ' || l_master_id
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

        else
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
        elsif l_master_parent_id is null then 
            -- No parent and no duplicates > move ahead
            gom_complete_wf_step_bot(p_instance_id);
        end if;

    end if; -- End the p_rerun = 0 condition

    return;
exception
    when others then
        gom_write_log('ERROR: GOM_LITERATURE_DUPLICATE_SEARCH - Error processing record '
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

