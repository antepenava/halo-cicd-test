-- liquibase formatted sql
-- changeset HALO:1764246101126 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_validate_all_elements.sql
-- sqlcl_snapshot src/database/halo/functions/gom_validate_all_elements.sql:null:48a2bb489ed8f6bf56d856779552e8ba6f25c42e:create

create or replace function halo.gom_validate_all_elements (
    p_master_id in number,
    p_wf_id     in number
) return numval1_array
    pipelined
is 
------------------------------------------------ 
-- Purpose:            This functions returns workflow step id's that have configured validation rules on them and have validation errors present in the whole workflow 
-- Input/Output:       
--                     p_master_id,P_WF_ID
--                     
-- Changes:            1.0, DH, Created 15-10-2024

------------------------------------------------ 

    l_element_name varchar2(500);
    l_numvals      numval1_array;
    l_currrev      number := gom_current_prec_revision(p_master_id);
    type l_valrecordtype is record (
        val varchar2(32000)
    );
    type l_valrecordtable is
        table of l_valrecordtype index by pls_integer;
    l_valrecords   l_valrecordtable;
    --this is the same query used in gom_validate_elements procedure only the where condition is different

    cursor l_rules is
    select
        val.lv_charval5,
        val.lv_charval2                     query,
        replace(elem.lv_charval1, '''', '') element_name
    from
             gom_lv form_element_link  
            -- Check for process level filters 
        join gom_process_master gm on gm.current_revision = 1
                                      and gm.master_id = p_master_id
                                      and ( gm.master_coreprocess = lv_limit_to_process
                                            or lv_limit_to_process is null )
        join gom_lv             elem on elem.lv_refid = 103
                            and elem.lv_numval1 = form_element_link.lv_numval2
        join gom_lv             val on val.lv_refid = 104
                           and val.lv_numval1 = form_element_link.lv_numval3
                           and val.lv_numval3 = 1 -- Exclude tags 
    where
            form_element_link.lv_refid = 102
        and val.lv_charval5 in (
            select
                wf_task_id
            from
                gom_wf_tasks
            where
                wf_id = p_wf_id
        );-- this is the new addition, its looking at the configuration of validation rule if exists in specific workflow
begin
    l_numvals := numval1_array();
    for rec in l_rules loop
        l_element_name := rec.element_name;
        if
            instr(rec.query, 'select ') = 1
            and instr(rec.query, ';') = 0
        then
        -- Run validation statement dynamically and get output / error 
            begin
                -- Dynamically execute the validation query
                execute immediate rec.query
                bulk collect
                into l_valrecords
                    using p_master_id;

                -- Loop over results and add to l_numvals
                for indx in 1..l_valrecords.count loop
                    l_numvals.extend;
                    l_numvals(l_numvals.count) := rec.lv_charval5;
                end loop;

            exception
                when no_data_found then
    -- Continue to next rule if no data is found
                    continue;
                when others then
                    gom_write_log('ERROR: GOM_VALIDATE_ELEMENTS - '
                                  || sqlerrm
                                  || '. Please check that you have configured both the Validation, the Form - Element link and the Element itself. Validation: ' || l_element_name
                                  );
                    continue; -- Move to next rule
            end;

        else
            gom_write_log('ERROR: GOM_VALIDATE_ELEMENTS - skipping validation, since the query do not comply with the format "select .." or contains invalid characters'
            );
        end if;

    end loop;

    for i in 1..l_numvals.count loop
        pipe row ( l_numvals(i) );
    end loop;

    return;
exception
    when others then
        return;
end;
/

