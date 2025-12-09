-- liquibase formatted sql
-- changeset HALODB:1764329131512 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_lv_metadata_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_lv_metadata_entity_id.sql:null:aa2a4aef2e4e00f203a78ca4a6a4048faef6d6e0:create

create index halodb.idx_gom_lv_metadata_entity_id on
    halodb.gom_lv_metadata (
        entity_id
    );

