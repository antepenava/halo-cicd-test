-- liquibase formatted sql
-- changeset HALO:1764246522990 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_set_primary_doc.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_set_primary_doc.sql:null:20384d9f22f6ae444286ea0ec0d946a8b84865a0:create

create or replace procedure halo.gom_set_primary_doc (
    p_wf_task_instance_id in number
) as

------------------------------------------------  
-- Purpose:           This procedure updates gom_attachment.is_primary for primary and non-primary documents
-- Input/Output:       
-- Changes:            1.0 2023-01-13, Created    
--                     2.0, 2023-01-17 psp, updated task completion to use generic setup. Removed error raise request (errors are handled by automation framework)              
------------------------------------------------   

    l_master_id               number := gom_get_instance_master_id(p_wf_task_instance_id);
    l_wf_task_instance_taskid gom_wf_task_instance.wf_task_instance_taskid%type;
    l_nexttask_id             number;
    v_errorstring             varchar2(4000);
    cursor c1 is
    select
        id,
        object_store_ref_key,
        filename
    from
        gom_attachment
    where
            master_id = l_master_id
        and upper(object_store_ref_key) like '%.PDF';

begin
    begin
        for i in c1 loop
            if upper(i.filename) like '%CIOMS%'
               or upper(i.filename) like 'F_\_%' escape '\' then
                update gom_attachment
                set
                    is_primary = 1
                where
                    id = i.id;

            else
                update gom_attachment
                set
                    is_primary = 0
                where
                    id = i.id;

            end if;
        end loop;
    end;

    begin
        gom_complete_wf_step(p_wf_task_instance_id, current_date);
    exception
        when others then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'ERROR: Could not get next workflow task id.',
                p_pending_jobs => 0
            );

            v_errorstring := 'ERROR: Could not get next workflow task id.'
                             || sqlerrm
                             || chr(13)
                             || chr(10)
                             || dbms_utility.format_error_backtrace();

            halo_db_logger.write_log('SET_PRIMARY_DOC', 'HALO', 'GOM_SET_PRIMARY_DOC', 'GOM_SET_PRIMARY_DOC', 4,
                                     v_errorstring);
            return;
    end;

exception
    when others then
        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => 1,
            p_notes        => 'ERROR: Unexpected error, please contact admistrator.',
            p_pending_jobs => 0
        );

        v_errorstring := 'ERROR: Unexpected Error .'
                         || sqlerrm
                         || chr(13)
                         || chr(10)
                         || dbms_utility.format_error_backtrace();

        halo_db_logger.write_log('SET_PRIMARY_DOC', 'HALO', 'GOM_SET_PRIMARY_DOC', 'GOM_SET_PRIMARY_DOC', 4,
                                 v_errorstring);
end;
/

