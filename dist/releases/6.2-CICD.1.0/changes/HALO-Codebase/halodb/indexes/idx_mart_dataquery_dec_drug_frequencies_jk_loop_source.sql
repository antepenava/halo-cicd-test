-- liquibase formatted sql
-- changeset HALODB:1764329173611 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mart_dataquery_dec_drug_frequencies_jk_loop_source.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mart_dataquery_dec_drug_frequencies_jk_loop_source.sql:null:2103b04334e035ea6fc72c72d40334b6a9b2b86a:create

create index halodb.idx_mart_dataquery_dec_drug_frequencies_jk_loop_source on
    halodb.mart_dataquery_dec_drug_frequencies_jk_loop (
        source
    );

