-- liquibase formatted sql
-- changeset HALODB:1764329248471 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mv_gom_page34_eu_licences_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mv_gom_page34_eu_licences_entity_id.sql:null:1b3417dbd2a2aa856c5ce9533b9fb55ea717f520:create

create index halodb.idx_mv_gom_page34_eu_licences_entity_id on
    halodb.mv_gom_page34_eu_licences (
        entity_id
    );

