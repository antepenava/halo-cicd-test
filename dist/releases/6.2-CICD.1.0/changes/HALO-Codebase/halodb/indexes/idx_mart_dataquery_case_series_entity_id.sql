-- liquibase formatted sql
-- changeset HALODB:1764329172993 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mart_dataquery_case_series_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mart_dataquery_case_series_entity_id.sql:null:34857081a69e8d7d4b0aa3e6f2ca1e241215c430:create

create index halodb.idx_mart_dataquery_case_series_entity_id on
    halodb.mart_dataquery_case_series (
        entity_id
    );

