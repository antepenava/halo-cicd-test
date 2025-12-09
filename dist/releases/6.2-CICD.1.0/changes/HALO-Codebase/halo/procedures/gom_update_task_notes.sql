-- liquibase formatted sql
-- changeset HALO:1764246554334 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_update_task_notes.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_update_task_notes.sql:null:301e9e2b967860c787cb1e8b57dae7da13d9ea4b:create

create or replace procedure halo.gom_update_task_notes (
    p_instance_id  number,
    p_flag         number,
    p_notes        varchar2,
    p_pending_jobs number
) is  
------------------------------------------------  
-- Purpose:            Updates the task notes (appending) 
-- Input/Output:       p_instance_id: The ID of the workflow task instance triggering the update. If a true FU is found (using WWUID keywords) the case is automatically tagged as Follow-up and added as child to the Intial record 
-- Changes:            1.0, 2021-12-17 Created (PSP)  
--                     2.0, 2022-06-12 PSP, Minor update to limit length when exceeding 4000 chars
--                     2.1, 2022-11-10 PSP, General error handling update (catch exceptions)
--                      
------------------------------------------------   

    l_notes clob;
begin
    begin
        select
            wf_task_instance_notes
        into l_notes
        from
            gom_wf_task_instance
        where
            wf_task_instance_id = p_instance_id;

    exception
        when no_data_found then
            l_notes := null;
            gom_write_log('ERROR: GOM_UPDATE_TASK_NOTES. No details found for instance id '
                          || p_instance_id
                          || '. Notes (truncated): ' || dbms_lob.substr(p_notes, 2000));

    end;

    if l_notes is null then
        l_notes := p_notes;
    elsif length(l_notes) + length(p_notes) < 3995 then
        dbms_lob.append(l_notes, '. ' || p_notes);
    else
        dbms_lob.append(l_notes, '. ' || p_notes);
        l_notes := substr(p_notes, 1, 3980)
                   || ' [...] '; -- We do not log more than 4000 chars in the notes 
    end if;

    update gom_wf_task_instance
    set
        wf_task_instance_async_job_pending = p_pending_jobs,
        wf_flag_task_step = p_flag,
        wf_task_instance_notes = l_notes
    where
        wf_task_instance_id = p_instance_id;

exception
    when others then
        gom_write_log('ERROR: GOM_UPDATE_TASK_NOTES ' || sqlerrm);
end;
/

