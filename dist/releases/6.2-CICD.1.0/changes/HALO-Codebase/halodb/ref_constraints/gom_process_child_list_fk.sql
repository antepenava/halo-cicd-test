-- liquibase formatted sql
-- changeset HALODB:1764329632123 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\gom_process_child_list_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/gom_process_child_list_fk.sql:null:d16d7e2e7339b4a9c8124f35ba9f15654371aead:create

alter table halodb.gom_process_child_list
    add constraint gom_process_child_list_fk
        foreign key ( master_id,
                      master_revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
                on delete cascade
        disable;

