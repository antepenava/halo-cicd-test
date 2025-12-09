-- liquibase formatted sql
-- changeset HALODB:1764329173278 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mart_dataquery_dec_drug_frequencies_jk_loop_ak.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mart_dataquery_dec_drug_frequencies_jk_loop_ak.sql:null:c2f84b463239279d07704efb7fad436ad6ecae39:create

create index halodb.idx_mart_dataquery_dec_drug_frequencies_jk_loop_ak on
    halodb.mart_dataquery_dec_drug_frequencies_jk_loop (
        run_master_id,
        run_revision
    );

