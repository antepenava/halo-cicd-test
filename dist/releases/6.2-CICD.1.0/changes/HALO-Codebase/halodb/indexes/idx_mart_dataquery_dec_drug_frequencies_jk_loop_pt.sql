-- liquibase formatted sql
-- changeset HALODB:1764329173414 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mart_dataquery_dec_drug_frequencies_jk_loop_pt.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mart_dataquery_dec_drug_frequencies_jk_loop_pt.sql:null:9d1ce7fd19e369b4168e39cae1d0a727b5ecd23e:create

create index halodb.idx_mart_dataquery_dec_drug_frequencies_jk_loop_pt on
    halodb.mart_dataquery_dec_drug_frequencies_jk_loop (
        event_pt
    );

