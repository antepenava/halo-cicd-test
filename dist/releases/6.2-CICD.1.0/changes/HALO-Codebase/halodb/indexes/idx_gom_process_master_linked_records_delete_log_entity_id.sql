-- liquibase formatted sql
-- changeset HALODB:1764329136861 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_master_linked_records_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_master_linked_records_delete_log_entity_id.sql:null:df18c9ba6fa10961d6558c70d697ff77764d9bd1:create

create index halodb.idx_gom_process_master_linked_records_delete_log_entity_id on
    halodb.gom_process_master_linked_records_delete_log (
        entity_id
    );

