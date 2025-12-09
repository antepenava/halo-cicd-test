-- liquibase formatted sql
-- changeset HALODB:1764329173347 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mart_dataquery_dec_drug_frequencies_jk_loop_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mart_dataquery_dec_drug_frequencies_jk_loop_entity_id.sql:null:0c05ee8715536b764f7de5d64cf4b645116a367d:create

create index halodb.idx_mart_dataquery_dec_drug_frequencies_jk_loop_entity_id on
    halodb.mart_dataquery_dec_drug_frequencies_jk_loop (
        entity_id
    );

