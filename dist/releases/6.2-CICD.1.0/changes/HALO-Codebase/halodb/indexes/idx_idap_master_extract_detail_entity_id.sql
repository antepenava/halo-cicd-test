-- liquibase formatted sql
-- changeset HALODB:1764329166820 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_idap_master_extract_detail_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_idap_master_extract_detail_entity_id.sql:null:553d68268bcfd9c01aa277abc3f76d892bb7861a:create

create index halodb.idx_idap_master_extract_detail_entity_id on
    halodb.idap_master_extract_detail (
        entity_id
    );

