-- liquibase formatted sql
-- changeset HALODB:1764329173798 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mart_dataquery_dec_drug_frequencies_jk_select_pt.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mart_dataquery_dec_drug_frequencies_jk_select_pt.sql:null:fed45dd6c7b218427e9ebb925f3f9a4cb8f704d1:create

create index halodb.idx_mart_dataquery_dec_drug_frequencies_jk_select_pt on
    halodb.mart_dataquery_dec_drug_frequencies_jk_select (
        event_pt
    );

