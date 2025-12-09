-- liquibase formatted sql
-- changeset HALODB:1764329174450 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mart_dataquery_dec_ll_event_pt.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mart_dataquery_dec_ll_event_pt.sql:null:0435dc00e29525033852ecf5b481d9a5230c45b0:create

create index halodb.idx_mart_dataquery_dec_ll_event_pt on
    halodb.mart_dataquery_dec_ll (
        event_pt
    );

