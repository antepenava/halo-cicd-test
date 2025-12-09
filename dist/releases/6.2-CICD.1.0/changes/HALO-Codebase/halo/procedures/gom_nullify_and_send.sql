-- liquibase formatted sql
-- changeset HALO:1764246500491 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_nullify_and_send.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_nullify_and_send.sql:null:602999b466fd28183240bbf56af10ce2c6783eef:create

create or replace procedure halo.gom_nullify_and_send (
    p_instance_id in number
) is
------------------------------------------------ 
-- Purpose:            Nullifies a ICSR and calls the signal automation 
--                     Created for MHRA in CUST-931
-- Input/Output:       
-- Changes:            1.0, 26-07-2024 VK, created
--                     
------------------------------------------------  

    v_master_id     number := gom_get_instance_master_id(p_instance_id);
    v_revision      number;
    v_master_id_old number;
    v_revision_old  number;
    v_new_revision  number;
    v_old_id        varchar2(100 char);
    v_old_local_id  varchar2(100 char);
begin
    v_revision := gom_new_proc_rec_revision(v_master_id);
    update gom_e2br3_c
    set
        c_1_11_1 = 1,
        c_1_11_2 = 'Duplicate ICSR',
        c_1_2 = current_timestamp,
        c_1_5 = to_char(current_timestamp, 'YYYYMMDD')
    where
            master_id = v_master_id
        and revision = v_revision;

    update gom_wf_task_instance
    set
        process_record_revision = v_revision
    where
        wf_task_instance_id = p_instance_id;

    gom_update_task_notes(
        p_instance_id  => p_instance_id,
        p_flag         => 0,
        p_notes        => 'ICSR file sucessfully nullified',
        p_pending_jobs => 0
    );

    gom_submit_icsr_for_signalling(p_wf_task_instance_id => p_instance_id);
exception
    when others then
        gom_update_task_notes(
            p_instance_id  => p_instance_id,
            p_flag         => 1,
            p_notes        => 'ICSR nullification failed',
            p_pending_jobs => 0
        );
end gom_nullify_and_send;
/

