-- liquibase formatted sql
-- changeset HALO:1764246475407 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_device_case_data_delete.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_device_case_data_delete.sql:null:5089592aba1cd9b1c30e15495a3c99b2dc87bed3:create

create or replace procedure halo.gom_device_case_data_delete (
    p_master_id number,
    p_revision  number
)
/******************************************************************************************************************
File Name     : GOM_DEVICE_CASE_DATA_DELETE
Purpose       : Device Case cleanup along with child communications.
Change History
1.0 Praveen Gupta       Initial version
******************************************************************************************************************/ as
    p_bucket varchar2(1000) := gom_get_common_profile_value('S3 Integration', 'S3_PROCESSREC_FOLDER');
begin
    --Delete all child communication records of master record to be deleted
    for rec_comm in (
        select
            master_id,
            revision
        from
            gom_process_master
        where
                master_parent_id = p_master_id
            and revision = p_revision
            and master_wf_id in (
                select
                    wf_id
                from
                    gom_wf
                where
                    upper(wf_name) = 'DEVICE INCIDENTS CORRESPONDENCE'
            )
    ) loop
        for attach_rec in (
            select
                object_store_ref_key
            from
                gom_attachment
            where
                    master_id = rec_comm.master_id
                and revision = rec_comm.revision
        ) loop
            gom_delete_s3_object(attach_rec.object_store_ref_key, p_bucket);
            gom_delete_attachment(attach_rec.object_store_ref_key);
        end loop;

        delete from gom_notifications
        where
                master_id = rec_comm.master_id
            and master_revision = rec_comm.revision;

        delete from gom_wf_task_instance
        where
                wf_task_processrecordid = rec_comm.master_id
            and process_record_revision = rec_comm.revision;

        delete from gom_process_child
        where
                child_id = rec_comm.master_id
            and child_revision = rec_comm.revision;

        delete from gom_process_master
        where
                master_id = rec_comm.master_id
            and revision = rec_comm.revision;

    end loop;

    for attach_rec in (
        select
            object_store_ref_key
        from
            gom_attachment
        where
                master_id = p_master_id
            and revision = p_revision
    ) loop
        gom_delete_s3_object(attach_rec.object_store_ref_key, p_bucket);
        gom_delete_attachment(attach_rec.object_store_ref_key);
    end loop;

    mir_management.delete_mir(p_master_id, p_revision);
    delete from gom_device_import_log
    where
            master_id = p_master_id
        and revision = p_revision;

    delete from gom_wf_task_instance
    where
            wf_task_processrecordid = p_master_id
        and process_record_revision = p_revision;

    delete from gom_process_child
    where
            child_id = p_master_id
        and child_revision = p_revision;

    delete from gom_process_master
    where
            master_id = p_master_id
        and revision = p_revision;

    commit;
exception
    when others then
        gom_e2br3_proc_icsr_json_import_log('ERROR',
                                            'GOM_COMM_MIGRATION',
                                            substr(sqlerrm, 1, 1000),
                                            'NA');
end gom_device_case_data_delete;
/

