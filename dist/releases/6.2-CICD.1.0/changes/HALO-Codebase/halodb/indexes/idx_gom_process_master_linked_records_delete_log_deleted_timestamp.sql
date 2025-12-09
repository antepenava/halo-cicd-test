-- liquibase formatted sql
-- changeset HALODB:1764329136802 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_master_linked_records_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_master_linked_records_delete_log_deleted_timestamp.sql:null:56a25b1b1211845ecb01ca93328a1efec19cf86d:create

create index halodb.idx_gom_process_master_linked_records_delete_log_deleted_timestamp on
    halodb.gom_process_master_linked_records_delete_log (
        deleted_timestamp
    );

