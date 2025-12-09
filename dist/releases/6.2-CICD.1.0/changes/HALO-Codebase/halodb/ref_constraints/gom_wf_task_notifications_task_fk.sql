-- liquibase formatted sql
-- changeset HALODB:1764329633609 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\gom_wf_task_notifications_task_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/gom_wf_task_notifications_task_fk.sql:null:86d993eaead2e35827433374a3034241961a710b:create

alter table halodb.gom_wf_task_notifications
    add constraint gom_wf_task_notifications_task_fk
        foreign key ( wf_task_id,
                      wf_id,
                      entity_id )
            references halodb.gom_wf_tasks ( wf_task_id,
                                             wf_id,
                                             entity_id )
                on delete cascade
        enable;

