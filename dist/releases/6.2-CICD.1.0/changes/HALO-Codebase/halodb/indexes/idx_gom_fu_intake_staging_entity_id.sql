-- liquibase formatted sql
-- changeset HALODB:1764329130001 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_fu_intake_staging_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_fu_intake_staging_entity_id.sql:null:47065ed16ed584333a11536a580b013d42298653:create

create index halodb.idx_gom_fu_intake_staging_entity_id on
    halodb.gom_fu_intake_staging (
        entity_id
    );

