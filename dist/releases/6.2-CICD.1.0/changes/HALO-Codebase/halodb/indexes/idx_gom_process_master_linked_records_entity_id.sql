-- liquibase formatted sql
-- changeset HALODB:1764329136975 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_master_linked_records_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_master_linked_records_entity_id.sql:null:64c22cf2dfda442050656368be3b406e92b2aab0:create

create index halodb.idx_gom_process_master_linked_records_entity_id on
    halodb.gom_process_master_linked_records (
        entity_id
    );

