-- liquibase formatted sql
-- changeset HALODB:1764329173546 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mart_dataquery_dec_drug_frequencies_jk_loop_slice.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mart_dataquery_dec_drug_frequencies_jk_loop_slice.sql:null:884bf714f4bd6843bc2d90fdc0fe4220d15772fa:create

create index halodb.idx_mart_dataquery_dec_drug_frequencies_jk_loop_slice on
    halodb.mart_dataquery_dec_drug_frequencies_jk_loop (
        data_slice_seq_no
    );

