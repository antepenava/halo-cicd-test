-- liquibase formatted sql
-- changeset HALODB:1764329173676 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mart_dataquery_dec_drug_frequencies_jk_select_ak.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mart_dataquery_dec_drug_frequencies_jk_select_ak.sql:null:eaf5f687a72d8e339ca3fda63f4f28da47ad62e7:create

create index halodb.idx_mart_dataquery_dec_drug_frequencies_jk_select_ak on
    halodb.mart_dataquery_dec_drug_frequencies_jk_select (
        run_master_id,
        run_revision
    );

