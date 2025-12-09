-- liquibase formatted sql
-- changeset HALODB:1764329174162 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mart_dataquery_dec_drug_frequencies_slice.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mart_dataquery_dec_drug_frequencies_slice.sql:null:33e425916c19cdbcf4bd0eaf4f5aabf79110b287:create

create index halodb.idx_mart_dataquery_dec_drug_frequencies_slice on
    halodb.mart_dataquery_dec_drug_frequencies (
        data_slice_seq_no
    );

