-- liquibase formatted sql
-- changeset HALODB:1764329633493 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\gom_wf_task_instance_record_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/gom_wf_task_instance_record_fk.sql:null:e53eaef65a2f6474aa206faa92cdeeccd6c9e659:create

alter table halodb.gom_wf_task_instance
    add constraint gom_wf_task_instance_record_fk
        foreign key ( wf_task_processrecordid,
                      process_record_revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
                on delete cascade
        disable;

