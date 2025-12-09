-- liquibase formatted sql
-- changeset HALODB:1764329173135 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mart_dataquery_dec_drug_frequencies_ak.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mart_dataquery_dec_drug_frequencies_ak.sql:null:98337cc0b089e670a51a0faf5e8f4be8b191fd82:create

create index halodb.idx_mart_dataquery_dec_drug_frequencies_ak on
    halodb.mart_dataquery_dec_drug_frequencies (
        run_master_id,
        run_revision
    );

