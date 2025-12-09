-- liquibase formatted sql
-- changeset HALO:1764324980558 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_validate_elements.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_validate_elements.sql:null:63697ede1a5c9071dba8b118f0ba3213697963b1:create

create or replace procedure halo.gom_validate_elements (
    p_page_id      in number default null,
    p_master_id    in number,
    p_element_name in varchar2 default null,
    p_task_id      in number default null
) is  
------------------------------------------------  
-- Purpose:            This function validate and tags cases (based on code lists 102, 103 and 104). 
-- Input/Output:        
--                     p_page_id: ID of the page to validate 
--                     p_element_name: Name of element to validate (based on code list 103, DATAELEMENTS) - if blank, the whole page is validated (NOT USED CURRENTLY) 
--                     p_master_id: Record ID to validate. Revision is not provided, as validation is always made against the current revision 
--                     p_execute_validations: If 0, then just delete validation counts - do not re-run               
--                     p_task_id: ID of the task step (used to lookup the relevant pages to validate - only pages which are shown / active will be validated)    
-- Changes:            1.0, PSP, 05-04-2021 HALO 3.0 
--                     2.0, PSP, 22-09-2021 HALO 4.0, JIRA HAL-92, Added keyword logging and improved validation SQL format  
--                     3.0, PSP, 12-11-2021 Updated to split tagging and validation logic   
--                     3.1, PSP, 28-11-2021 Updated to fix filter condition error in the cursor 
--                     3.2, PSP, 07-06-2022 Added task level filter (missing, copied from the tags which did include the filter)
--                     4.0, JD, 12-02-2024 Update to clear all open validation errors (HLP-7894)
--                     6.1, VO, 15-01-2025 Applied the Left Join into cursor filter to show hide list on dataelement 
--                     and get wf_id and match with lv_numval3 if it is null then use dataelement name
--                     and Excluded hidden elements. (HLP-11664) 
--                     7.0, AKash, HLP-12830 - New condition added to Reset validations .
 
------------------------------------------------  
    l_errmsg              varchar2(4000);
    l_errcount            number := 0;
    l_currrev             number := gom_current_prec_revision(p_master_id);
    l_exists              number;
    l_val                 varchar2(500);
    l_element_name        varchar2(500);
    l_execute_validations number;
    type l_valrecordtype is record (
        val varchar2(32000)
    );
    type l_valrecordtable is
        table of l_valrecordtype index by pls_integer;
    l_valrecords          l_valrecordtable;
    cursor l_rules is
    select
        form_element_link.lv_id,
        form_element_link.lv_numval1                     page_id,
        elem.lv_numval1                                  element_id,
        replace(elem.lv_charval1, '''', '')              element_name,
        replace(val.lv_charval3, '''', '')               errmsg,
        val.lv_charval2                                  query,
        val.lv_numval2                                   score,
        replace(form_element_link.lv_charval1, '''', '') log_context,
        replace(val.lv_charval3, '''', '')               log_keyword,
        val.lv_numval5                                   warning
    from
             gom_lv form_element_link  
 
        -- check for process level filters 
        join gom_process_master gm on gm.current_revision = 1
                                      and gm.master_id = p_master_id
                                      and ( gm.master_coreprocess = lv_limit_to_process
                                            or lv_limit_to_process is null )
        join gom_lv             elem on elem.lv_refid = 103
                            and elem.lv_numval1 = form_element_link.lv_numval2
        join gom_lv             val on val.lv_refid = 104
                           and val.lv_numval1 = form_element_link.lv_numval3
                           and val.lv_numval3 = 1 -- Exclude tags 
        left join gom_lv             show_hide on show_hide.lv_refid = 1003
                                      and show_hide.lv_charval1 = elem.lv_charval1
                                      and gm.master_wf_id = nvl(show_hide.lv_numval3, gm.master_wf_id) -- Join with Dataelements show/hide codelist (lv_refid = 1003) HLP-11664
    where
            form_element_link.lv_refid = 102
        and ( val.lv_charval5 is null
              or p_task_id = val.lv_charval5 ) -- Workflow task filter 
        and nvl(show_hide.lv_numval2, 0) != 1 -- Exclude hidden elements HLP-11664
        and ( val.lv_numval5 = 1
              or nvl(val.lv_numval5, 0) = 0 )
        and ( 
            -- Page filter 
         ( form_element_link.lv_numval1 = p_page_id ) 
         
            -- Always run main page validations 
              or form_element_link.lv_numval1 = 119  
         
            -- workflow task (multiple pages) filter 
              or ( form_element_link.lv_numval1 in (
            select
                lv_numval3
            from
                     gom_wf_task_actions ga
                join gom_lv l on l.lv_refid = 9 -- Task actions 
                                 and ga.wf_task_action_id = l.lv_numval1 -- Task action ID 
                                 and ga.wf_task_id = nvl(p_task_id,
                                                         gom_wf_current_task_id(p_master_id))
        ) ) );

begin
    begin
        select
            wf_execute_field_validations
        into l_execute_validations
        from
            gom_wf_tasks
        where
            wf_task_id = nvl(p_task_id,
                             gom_wf_current_task_id(p_master_id));

    exception
        when others then
            return;
    end;

    if p_master_id is not null then
      -- Reset validations /*(HLP-7894)*/

        delete from gom_master_metadata
        where
            score_type in ( 2, 5 ) -- Quality & Warning scores 
            and master_id = p_master_id
            and master_revision = l_currrev
            and nvl(verified_state, 0) = 0 -- Not already accepted / rejected 
            ;

    end if;

    if
        p_master_id is not null
        and l_execute_validations in ( 1, 2 )
    then 

    -- -- Reset validations /*(HLP-7894)*/
    -- delete from gom_master_metadata 
    -- where score_type = 2 -- Quality scores 
    -- and master_id = p_master_id 
    -- and master_revision = l_currRev 
    -- and nvl(VERIFIED_STATE, 0) = 0 -- Not already accepted / rejected 
    -- ; 

        for rec in l_rules loop 

        -- If we have any accepted issues, then skip 
            select
                count(1)
            into l_exists
            from
                gom_master_metadata
            where
                    master_id = p_master_id
                and master_revision = l_currrev
                and dataelement_id = rec.lv_id
                and nvl(verified_state, 0) != 0; 
                    
        -- Make sure the task is configured to run validations 
            if l_exists = 0 then
                l_element_name := rec.element_name; -- For error logging 
         
            -- Calculate new quality scores based on validation rules 

                if
                    instr(
                        lower(rec.query),
                        'select '
                    ) = 1
                    and instr(rec.query, ';') = 0
                then 
               
            
               
                -- Run validation statement dynamically and get output / error 
                    begin
                        execute immediate rec.query
                        bulk collect
                        into l_valrecords
                            using p_master_id;
                        for indx in 1..l_valrecords.count loop
                            if nvl(rec.warning, 0) = 0 then
                                insert into gom_master_metadata (
                                    master_id,
                                    master_revision,
                                    create_time,
                                    dataelement_id,
                                    dataelement_name,
                                    score,
                                    score_type,
                                    reason_description,
                                    dataelement_value
                                ) values ( p_master_id,
                                           l_currrev,
                                           current_timestamp,
                                           rec.lv_id,
                                           rec.element_name,
                                           nvl(rec.score, 0),
                                           2,
                                           rec.errmsg,
                                           l_valrecords(indx).val );

                            else
                                insert into gom_master_metadata (
                                    master_id,
                                    master_revision,
                                    create_time,
                                    dataelement_id,
                                    dataelement_name,
                                    score,
                                    score_type,
                                    reason_description,
                                    dataelement_value
                                ) values ( p_master_id,
                                           l_currrev,
                                           current_timestamp,
                                           rec.lv_id,
                                           rec.element_name,
                                           nvl(rec.score, 0),
                                           5,
                                           rec.errmsg,
                                           l_valrecords(indx).val );

                            end if;
                        end loop;

                    exception
                        when no_data_found then
                            continue; -- Move to next rule 
                        when others then  
                    --GOM_WRITE_LOG('ERROR: GOM_VALIDATE_ELEMENTS - ' || SQLERRM || '. Please check that you have configured both the Validation, the Form - Element link and the Element itself. Validation: ' || l_element_name); 
                            gom_write_log('ERROR: GOM_VALIDATE_ELEMENTS - '
                                          || dbms_utility.format_error_backtrace
                                          || '. Please check that you have configured both the Validation, the Form - Element link and the Element itself. Validation: ' || l_element_name
                                          );
                            continue; -- Move to next rule 
                    end;

                else
                    gom_write_log('ERROR: GOM_VALIDATE_ELEMENTS - skipping validation, since the query do not comply with the format "select .." or contains invalid characters'
                    );
                end if;

            end if;

        end loop;
    end if;

exception
    when others then  
  --GOM_WRITE_LOG('ERROR: GOM_VALIDATE_ELEMENTS - ' || SQLERRM || '. Please check that you have configured both the Validation, the Form - Element link and the Element itself. Validation: ' || l_element_name); 
        gom_write_log('ERROR: GOM_VALIDATE_ELEMENTS - '
                      || dbms_utility.format_error_backtrace
                      || '. Please check that you have configured both the Validation, the Form - Element link and the Element itself. Validation: ' || l_element_name
                      );
end;
/

