-- liquibase formatted sql
-- changeset HALODB:1764329174598 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mart_dataquery_dec_ll_slice.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mart_dataquery_dec_ll_slice.sql:null:0de2d2f36445d329f2274711ddcac6f8652f6bc1:create

create index halodb.idx_mart_dataquery_dec_ll_slice on
    halodb.mart_dataquery_dec_ll (
        data_slice_seq_no
    );

