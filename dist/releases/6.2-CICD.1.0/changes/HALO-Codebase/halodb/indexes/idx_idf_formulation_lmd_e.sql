-- liquibase formatted sql
-- changeset HALODB:1764329168511 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_idf_formulation_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_idf_formulation_lmd_e.sql:null:864810d06ed66e3c1b67aa9d7b53af3c9c066b49:create

create index halodb.idx_idf_formulation_lmd_e on
    halodb.idf_formulation (
        last_modified_date,
        entity_id
    );

