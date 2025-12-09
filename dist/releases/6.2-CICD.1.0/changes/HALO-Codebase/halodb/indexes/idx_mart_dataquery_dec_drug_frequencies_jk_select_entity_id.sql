-- liquibase formatted sql
-- changeset HALODB:1764329173737 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mart_dataquery_dec_drug_frequencies_jk_select_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mart_dataquery_dec_drug_frequencies_jk_select_entity_id.sql:null:edd4d21c0da0110c071aee43a4e95310c5972fa5:create

create index halodb.idx_mart_dataquery_dec_drug_frequencies_jk_select_entity_id on
    halodb.mart_dataquery_dec_drug_frequencies_jk_select (
        entity_id
    );

