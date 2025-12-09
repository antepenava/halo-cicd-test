-- liquibase formatted sql
-- changeset HALODB:1764329253076 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_trend_batch_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_trend_batch_last_modified_date.sql:null:d6347d91d1e74c74456adaabc25dbdad804c8647:create

create index halodb.idx_trend_batch_last_modified_date on
    halodb.trend_batch (
        last_modified_date
    );

