-- liquibase formatted sql
-- changeset HALODB:1764329173064 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mart_dataquery_dec_device_frequencies_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mart_dataquery_dec_device_frequencies_entity_id.sql:null:f38a857d018ba8ed41a6713557489978ba15f153:create

create index halodb.idx_mart_dataquery_dec_device_frequencies_entity_id on
    halodb.mart_dataquery_dec_device_frequencies (
        entity_id
    );

