-- liquibase formatted sql
-- changeset HALODB:1764329174377 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mart_dataquery_dec_ll_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mart_dataquery_dec_ll_entity_id.sql:null:a7ecd6a32b7f19c3fdae5dfd6558b2bb4ead4b9c:create

create index halodb.idx_mart_dataquery_dec_ll_entity_id on
    halodb.mart_dataquery_dec_ll (
        entity_id
    );

