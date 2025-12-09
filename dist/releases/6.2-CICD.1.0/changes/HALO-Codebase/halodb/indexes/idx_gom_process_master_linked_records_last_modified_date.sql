-- liquibase formatted sql
-- changeset HALODB:1764329137034 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_master_linked_records_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_master_linked_records_last_modified_date.sql:null:e24f81b5e6fc8f7241ed9a24b82ea69f836c213d:create

create index halodb.idx_gom_process_master_linked_records_last_modified_date on
    halodb.gom_process_master_linked_records (
        last_modified_date
    );

