-- liquibase formatted sql
-- changeset HALODB:1764329174734 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mart_dataquery_run_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mart_dataquery_run_entity_id.sql:null:8c3e534daccf4c1ae5e198b03b551680fbcb6818:create

create index halodb.idx_mart_dataquery_run_entity_id on
    halodb.mart_dataquery_run (
        entity_id
    );

