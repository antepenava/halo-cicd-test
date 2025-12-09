-- liquibase formatted sql
-- changeset HALODB:1764329632190 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\gom_process_master_linked_records_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/gom_process_master_linked_records_fk.sql:null:841204a5f4aba3d6f16723330e5b76315cb0a6ff:create

alter table halodb.gom_process_master_linked_records
    add constraint gom_process_master_linked_records_fk
        foreign key ( master_id,
                      revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
        disable;

