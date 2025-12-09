-- liquibase formatted sql
-- changeset HALO:1764243470789 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_get_top_p_recs.sql
-- sqlcl_snapshot src/database/halo/functions/gom_get_top_p_recs.sql:null:e6af9dce9431d65319f80f0506ff0c041b9fc4da:create

create or replace function halo.gom_get_top_p_recs (
    p_process_id    in number,
    p_no_of_records number,
    p_user_id       varchar2
) 
------------------------------------------------ 
-- Purpose:            Returns a specified number of process records (based on last changed date) 
-- Input/Output:       p_process_id: Process ID, p_no_of_records: Number of records to return 
--                     returns a table with the master_ids found    
-- Version:            1.0, 2018-12-09 
-- Changes:            1.0, Created (PSP) 
 return gom_master_id is

    top_five_recs gom_master_id := gom_master_id();
    records_found number; 
    -- Get latest revision of all process records (for the selected process_id) 
    cursor all_recs is
    select
        gm.master_id,
        gi.wf_task_instance_id
    from
             gom_process_master gm
        join gom_wf_task_instance gi on gi.wf_task_processrecordid = gm.master_id
                                        and wf_task_instance_completed = 0
    where
            gm.master_coreprocess = p_process_id
        and ( gm.master_orgentity_id is null
              or gom_user_is_admin() = 1
              or gm.master_orgentity_id in (
            select
                orgentity_id
            from
                view_user_organization_access_list
            where
                user_login_id = v('APP_USER')
        ) )
        and gm.current_revision = 1
        and nvl(master_deactivated, 0) = 0
    order by
        gm.master_lastchanged desc;

    master_rec    all_recs%rowtype;
begin 
    -- Loop through all records and find the top five latest records where the user has a task 
    records_found := 0;
    open all_recs;
    fetch all_recs into master_rec;
    while
        all_recs%found
        and records_found < p_no_of_records
    loop
        if gom_user_task_instance_access(master_rec.wf_task_instance_id, p_user_id) > 0 then
            records_found := records_found + 1;
            top_five_recs.extend(1);
            top_five_recs(records_found) := master_rec.master_id;
        end if;

        fetch all_recs into master_rec;
    end loop;

    close all_recs;
    return top_five_recs;
end;
/

