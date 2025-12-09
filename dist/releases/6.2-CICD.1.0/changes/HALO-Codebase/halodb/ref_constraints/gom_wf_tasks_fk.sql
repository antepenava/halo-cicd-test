-- liquibase formatted sql
-- changeset HALODB:1764329633728 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\gom_wf_tasks_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/gom_wf_tasks_fk.sql:null:89821b062ed58653a0ad86a8e71990611e7a3308:create

alter table halodb.gom_wf_tasks
    add constraint gom_wf_tasks_fk
        foreign key ( wf_id,
                      entity_id )
            references halodb.gom_wf ( wf_id,
                                       entity_id )
                on delete cascade
        enable;

