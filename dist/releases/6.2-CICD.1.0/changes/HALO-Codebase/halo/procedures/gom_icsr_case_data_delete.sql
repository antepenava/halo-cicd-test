-- liquibase formatted sql
-- changeset HALO:1764246491961 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_icsr_case_data_delete.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_icsr_case_data_delete.sql:null:82bf7969b494ca6c87105b4ae391031062d8e07f:create

create or replace procedure halo.gom_icsr_case_data_delete (
    p_master_id number,
    p_revision  number
)
/******************************************************************************************************************
File Name     : GOM_ICSR_CASE_DATA_DELETE
Purpose       : ICSR Case cleanup
Change History
1.0 Praveen Gupta		Initial Version
******************************************************************************************************************/ as
    p_bucket varchar2(1000) := gom_get_common_profile_value('S3 Integration', 'S3_PROCESSREC_FOLDER');
begin
	--Delete all child communication records of original master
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
                    upper(wf_name) = 'MEDICINE INCIDENT CORRESPONDENCE'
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
            halo.gom_attachment
        where
                master_id = p_master_id
            and revision = p_revision
    ) loop
        gom_delete_s3_object(attach_rec.object_store_ref_key, p_bucket);
        gom_delete_attachment(attach_rec.object_store_ref_key);
    end loop;

    gom_e2br3_case_data_delete(p_master_id, p_revision);
    commit;
exception
    when others then
        gom_e2br3_proc_icsr_json_import_log('ERROR',
                                            'GGOM_ICSR_CASE_DATA_DELETE',
                                            substr(sqlerrm, 1, 1000),
                                            'NA');
        rollback;
end gom_icsr_case_data_delete;
/

