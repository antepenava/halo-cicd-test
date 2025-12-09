-- liquibase formatted sql
-- changeset HALODB:1764329174521 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mart_dataquery_dec_ll_signal_product_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mart_dataquery_dec_ll_signal_product_name.sql:null:fe6bbc0edb699850ed512a4727b661e48bb59481:create

create index halodb.idx_mart_dataquery_dec_ll_signal_product_name on
    halodb.mart_dataquery_dec_ll (
        signal_product_name
    );

