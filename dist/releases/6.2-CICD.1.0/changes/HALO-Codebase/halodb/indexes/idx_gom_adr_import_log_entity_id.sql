-- liquibase formatted sql
-- changeset HALODB:1764329107724 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_adr_import_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_adr_import_log_entity_id.sql:null:a60afd1674fcd10fd26a3ca8f5f0a5c392e9bb65:create

create index halodb.idx_gom_adr_import_log_entity_id on
    halodb.gom_adr_import_log (
        entity_id
    );

