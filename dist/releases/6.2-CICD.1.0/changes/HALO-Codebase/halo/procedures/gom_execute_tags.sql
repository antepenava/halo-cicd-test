-- liquibase formatted sql
-- changeset HALO:1764324929747 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_execute_tags.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_execute_tags.sql:null:dba248373d1911566c83f7d19558d5e676a6d1db:create

create or replace procedure halo.gom_execute_tags (
    p_master_id  in number,
    p_wf_task_id number default null,
    p_alwaysrun  number default 0
) is  
------------------------------------------------  
-- Purpose:            This function execute automatic tagging of cases (based on code list 104) 
-- Input/Output:        
--                     p_master_id: Record ID to tag. Revision is not provided, as tagging is always made against the current revision 
--                     p_wf_task_id: Workflow task to evaluate (matched against the workflow ID task criteria on the validation rule) Optional 
-- Changes:            1.0, PSP, 05-04-2021 HALO 3.0 
--                     2.0, PSP, 22-09-2021 HALO 4.0, Split into seperate procedure 
--                     2.1, psp, 02-12-2021 Added removal of obsolete tags (OBS: this only works if the Tag rule name is identical to the tag name) 
--                     2.2, PSP, 03-12-2021 Added score 
--                     2.3, psp, 11-12-2021 Added l_auto_tag_user VARCHAR2(10) := 'Automatic tag';  
--                     2.4, psp, 16-12-2021 Added execution order and added p_wf_task_id   
--                     2.5, psp, 26-02-2022 Updated to support automatic title calcuation based on keywords (JIRA-HLP-494)
--                     2.6, psp, 14-06-2023 Updated the l_wf_task_id to default to the current task of the record HLP-5258 
--                     2.7, psp, 16-06-2023, Added p_alwaysRun (HLP-5174) 
--                     2.8, psp, 15-01-2024, HLP-7710, Add kewords if the attribute generateIfBlank is set to yes (or if the keyword has a value)
--                     2.9, gk, 07-04-2024, improved debugging
------------------------------------------------  
    l_errmsg              varchar2(4000);
    l_errcount            number := 0;
    l_currrev             number := gom_current_prec_revision(p_master_id);
    l_val                 varchar2(4000);
    l_element_name        varchar2(500);
    l_execute_validations number;
    l_auto_tag_user       varchar2(20) := 'Automatic tag';
    l_autotitlecontext    varchar2(50);
    l_wf_task_id          number := nvl(p_wf_task_id,
                               gom_wf_current_task_id(p_master_id));
    cursor l_rules is
    select
        val.lv_charval3        errmsg,
        val.lv_charval2        query,
        nvl(val.lv_numval2, 0) score,
        nvl(val.lv_numval4, 0) generateifblank,
        val.lv_charval1        name,
        val.lv_charval3        log_context
    from
             gom_lv val  
    -- check for process level filters 
        join gom_process_master gm on gm.current_revision = 1
                                      and gm.master_id = p_master_id
                                      and ( gm.master_coreprocess = val.lv_limit_to_process
                                            or val.lv_limit_to_process is null )
    where
            val.lv_refid = 104
        and val.lv_numval3 = 2 -- Tags 
        and ( val.lv_charval5 is null
              or l_wf_task_id = val.lv_charval5 ) -- Workflow task filter 
        and val.lv_charval2 is not null
    order by
        lv_charval4 asc nulls last -- Execution order 
        ;

begin
    if p_alwaysrun = 0 then
        begin
            select
                wf_execute_field_validations,
                wf_title_overwrite_tag
            into
                l_execute_validations,
                l_autotitlecontext
            from
                     gom_wf_tasks
                join gom_wf on gom_wf.wf_id = gom_wf_tasks.wf_id
            where
                wf_task_id = nvl(p_wf_task_id,
                                 gom_wf_current_task_id(p_master_id));

        exception
            when others then
                gom_write_log('ERROR: GOM_EXECUTE_TAGS: An error occured while running tags for Task ID'
                              || gom_wf_current_task_id(p_master_id)
                              || ' and Master ID ' || p_master_id);
                return;
        end;
    else
        l_execute_validations := 1;
    end if;

    if p_master_id is not null then
        if l_execute_validations in ( 1, 3 ) then -- Only run if task is configured to execute tags 
            for rec in l_rules loop
                l_element_name := rec.name;
                l_val := null;
                if rec.query is not null then
                    -- This part is there to prevent from injections / execution of multiple statements in one execute immediate block.
                    if
                        instr(rec.query, 'select ') = 1
                        and instr(rec.query, ';') = 0
                    then

                        -- Run validation statement dynamically and get output / error 
                        if p_master_id = 34839478 then
                            gom_write_log('INFO: GOM_EXECUTE_TAGS: '
                                          || rec.name
                                          || ' '
                                          || p_master_id
                                          || ', query: ' || rec.query);
                        end if;

                        begin
                            execute immediate rec.query
                            into l_val
                                using p_master_id;
                        exception
                            when no_data_found then  
                                
                                -- Remove tag if it is already present 

                                gom_remove_keywords(
                                    p_master_id   => p_master_id,
                                    p_keyword     => rec.name,
                                    p_context     => rec.log_context,
                                    p_modified_by => l_auto_tag_user
                                );
                            when others then
                                gom_write_log('ERROR: GOM_EXECUTE_TAGS: '
                                              || rec.name
                                              || ' '
                                              || sqlerrm
                                              || ', query: ' || rec.query);

                                l_element_name := null;
                                l_val := null;
                                continue; -- Move to next rule 
                        end; 

                        -- Log as keywords 
                        if
                            rec.log_context is not null
                            and ( l_val is not null
                                  or rec.generateifblank = 1 )
                        then
                            gom_add_keywords(
                                p_master_id   => p_master_id,
                                p_keyword     => l_val,
                                p_context     => rec.log_context,
                                p_confidence  => 1,
                                p_update      => 1,
                                p_score       => rec.score,
                                p_modified_by => l_auto_tag_user
                            );
                        end if;

                    else
                        gom_write_log('ERROR: GOM_EXECUTE_TAGS - skipping tagging for "'
                                      || rec.name
                                      || '", since the query do not comply with the format "select .." or contains invalid characters. Query: '
                                      || rec.query || sqlerrm);
                    end if;
                end if;

            end loop;

        end if;

    end if; 
    ----------------------------
    -- Automatic title (always run) - set title to the configured keyword if the title is not already populated
    ----------------------------
    if l_autotitlecontext is not null then
        update gom_process_master
        set
            master_title = (
                select
                    max(keyword)
                from
                    gom_process_master_x_keywords
                where
                    keyword is not null
                    and master_id = p_master_id
                    and context = l_autotitlecontext
            )
        where
            master_title is null
            and current_revision = 1
            and master_id = p_master_id;

    end if;
    ----------------------------
exception
    when others then
        gom_write_log('ERROR: GOM_EXECUTE_TAGS - '
                      || l_element_name
                      || ' - '
                      || sqlerrm || '. Please check that you have configured the validation correctly'); 
  --GOM_WRITE_LOG('ERROR: GOM_EXECUTE_TAGS - ' || l_element_name || ' - ' || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE || '. Please check that you have configured the validation correctly'); 
end;
/

