-- liquibase formatted sql
-- changeset HALODB:1764329248408 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mv_gom_page161_drug_codes_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mv_gom_page161_drug_codes_entity_id.sql:null:58fe12bc98d987c430c9c84f7a55854b7e998d75:create

create index halodb.idx_mv_gom_page161_drug_codes_entity_id on
    halodb.mv_gom_page161_drug_codes (
        entity_id
    );

