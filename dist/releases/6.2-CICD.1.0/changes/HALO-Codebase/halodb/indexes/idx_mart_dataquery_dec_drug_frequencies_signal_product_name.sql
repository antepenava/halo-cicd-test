-- liquibase formatted sql
-- changeset HALODB:1764329174100 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mart_dataquery_dec_drug_frequencies_signal_product_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mart_dataquery_dec_drug_frequencies_signal_product_name.sql:null:7c0583ac95ca7112fa25f9281d696a38c19cde8a:create

create index halodb.idx_mart_dataquery_dec_drug_frequencies_signal_product_name on
    halodb.mart_dataquery_dec_drug_frequencies (
        signal_product_name
    );

