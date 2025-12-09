-- liquibase formatted sql
-- changeset HALODB:1764329135322 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_orgentity_x_study_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_orgentity_x_study_entity_id.sql:null:7170fad992b466cb7153121eaa94df7c538b7f07:create

create index halodb.idx_gom_orgentity_x_study_entity_id on
    halodb.gom_orgentity_x_study (
        entity_id
    );

