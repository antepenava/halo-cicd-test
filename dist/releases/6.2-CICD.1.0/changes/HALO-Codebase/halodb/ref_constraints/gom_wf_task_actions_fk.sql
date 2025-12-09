-- liquibase formatted sql
-- changeset HALODB:1764329633434 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\gom_wf_task_actions_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/gom_wf_task_actions_fk.sql:null:77770a1bb12223fffbadef0b3842562d079c7f1e:create

alter table halodb.gom_wf_task_actions
    add constraint gom_wf_task_actions_fk
        foreign key ( wf_task_id,
                      wf_id,
                      entity_id )
            references halodb.gom_wf_tasks ( wf_task_id,
                                             wf_id,
                                             entity_id )
                on delete cascade
        enable;

