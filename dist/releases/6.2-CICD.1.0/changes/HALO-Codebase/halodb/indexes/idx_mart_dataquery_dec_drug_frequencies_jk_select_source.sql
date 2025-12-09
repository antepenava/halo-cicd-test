-- liquibase formatted sql
-- changeset HALODB:1764329173974 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mart_dataquery_dec_drug_frequencies_jk_select_source.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mart_dataquery_dec_drug_frequencies_jk_select_source.sql:null:98c244ee83c6dd54aeb8d65a067fdbef9a88577b:create

create index halodb.idx_mart_dataquery_dec_drug_frequencies_jk_select_source on
    halodb.mart_dataquery_dec_drug_frequencies_jk_select (
        source
    );

