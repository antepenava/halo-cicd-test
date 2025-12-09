-- liquibase formatted sql
-- changeset HALODB:1764329131944 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_lv_temp_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_lv_temp_entity_id.sql:null:bc78afc9bf76c07903c69f098e12938acd9f1a2c:create

create index halodb.idx_gom_lv_temp_entity_id on
    halodb.gom_lv_temp (
        entity_id
    );

