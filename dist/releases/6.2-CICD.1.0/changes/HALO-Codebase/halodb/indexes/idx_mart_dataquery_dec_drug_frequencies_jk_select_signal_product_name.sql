-- liquibase formatted sql
-- changeset HALODB:1764329173858 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mart_dataquery_dec_drug_frequencies_jk_select_signal_product_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mart_dataquery_dec_drug_frequencies_jk_select_signal_product_name.sql:null:0109d0346087730e7964bd96e882e6aba79da936:create

create index halodb.idx_mart_dataquery_dec_drug_frequencies_jk_select_signal_product_name on
    halodb.mart_dataquery_dec_drug_frequencies_jk_select (
        signal_product_name
    );

