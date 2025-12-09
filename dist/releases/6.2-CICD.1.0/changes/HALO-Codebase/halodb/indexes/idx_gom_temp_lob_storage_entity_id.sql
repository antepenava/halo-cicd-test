-- liquibase formatted sql
-- changeset HALODB:1764329143761 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_temp_lob_storage_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_temp_lob_storage_entity_id.sql:null:3fcff240b0aa3063b542eae5f415add5e4fe4a4d:create

create index halodb.idx_gom_temp_lob_storage_entity_id on
    halodb.gom_temp_lob_storage (
        entity_id
    );

