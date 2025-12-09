-- liquibase formatted sql
-- changeset HALODB:1764329174799 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mart_org_performance_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mart_org_performance_entity_id.sql:null:74fe5cff9799aa96fe70a14ad90ecd565439b801:create

create index halodb.idx_mart_org_performance_entity_id on
    halodb.mart_org_performance (
        entity_id
    );

