-- liquibase formatted sql
-- changeset HALODB:1764329173917 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mart_dataquery_dec_drug_frequencies_jk_select_slice.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mart_dataquery_dec_drug_frequencies_jk_select_slice.sql:null:c513e9d8780839a7cf0433fb522c2a1166f7c538:create

create index halodb.idx_mart_dataquery_dec_drug_frequencies_jk_select_slice on
    halodb.mart_dataquery_dec_drug_frequencies_jk_select (
        data_slice_seq_no
    );

