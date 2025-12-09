-- liquibase formatted sql
-- changeset HALODB:1764329632254 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\gom_process_master_linked_records_linkedfk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/gom_process_master_linked_records_linkedfk.sql:null:0bef86586b274a221fd5eb53a6d86237a24684b1:create

alter table halodb.gom_process_master_linked_records
    add constraint gom_process_master_linked_records_linkedfk
        foreign key ( linked_master_id,
                      linked_revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
        disable;

