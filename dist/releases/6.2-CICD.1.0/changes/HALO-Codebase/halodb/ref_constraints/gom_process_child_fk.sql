-- liquibase formatted sql
-- changeset HALODB:1764329632058 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\gom_process_child_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/gom_process_child_fk.sql:null:0e1ea0a13a6fa813660f1140b20ec80963145789:create

alter table halodb.gom_process_child
    add constraint gom_process_child_fk
        foreign key ( child_id,
                      child_revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
                on delete cascade
        disable;

