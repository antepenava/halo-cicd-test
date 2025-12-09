-- liquibase formatted sql
-- changeset HALODB:1764329173482 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mart_dataquery_dec_drug_frequencies_jk_loop_signal_product_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mart_dataquery_dec_drug_frequencies_jk_loop_signal_product_name.sql:null:c24e63781fed38e1cc99d6d48171f668b14d6ce3:create

create index halodb.idx_mart_dataquery_dec_drug_frequencies_jk_loop_signal_product_name on
    halodb.mart_dataquery_dec_drug_frequencies_jk_loop (
        signal_product_name
    );

