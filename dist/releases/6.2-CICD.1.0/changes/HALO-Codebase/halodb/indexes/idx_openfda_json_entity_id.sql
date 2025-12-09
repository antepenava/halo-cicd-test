-- liquibase formatted sql
-- changeset HALODB:1764329248791 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_openfda_json_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_openfda_json_entity_id.sql:null:1b42723def6ffd2e91bb2d4f23234f12eceef6fd:create

create index halodb.idx_openfda_json_entity_id on
    halodb.openfda_json (
        entity_id
    );

