-- liquibase formatted sql
-- changeset HALODB:1764329633668 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\gom_wf_task_notifications_wf_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/gom_wf_task_notifications_wf_fk.sql:null:87e0872eee400c5fee2480ef2c8b4faf9f26253d:create

alter table halodb.gom_wf_task_notifications
    add constraint gom_wf_task_notifications_wf_fk
        foreign key ( wf_id,
                      entity_id )
            references halodb.gom_wf ( wf_id,
                                       entity_id )
                on delete cascade
        enable;

