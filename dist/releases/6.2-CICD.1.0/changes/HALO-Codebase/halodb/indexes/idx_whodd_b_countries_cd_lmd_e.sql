-- liquibase formatted sql
-- changeset HALODB:1764329255198 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_countries_cd_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_countries_cd_lmd_e.sql:null:8522442cfa74cad86d50161084e6813ee1cba186:create

create index halodb.idx_whodd_b_countries_cd_lmd_e on
    halodb.whodd_b_countries_cd (
        last_modified_date,
        entity_id
    );

