-- liquibase formatted sql
-- changeset HALODB:1764329173197 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mart_dataquery_dec_drug_frequencies_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mart_dataquery_dec_drug_frequencies_entity_id.sql:null:384d8f256702cb39058dc1cea727327d7872adf7:create

create index halodb.idx_mart_dataquery_dec_drug_frequencies_entity_id on
    halodb.mart_dataquery_dec_drug_frequencies (
        entity_id
    );

