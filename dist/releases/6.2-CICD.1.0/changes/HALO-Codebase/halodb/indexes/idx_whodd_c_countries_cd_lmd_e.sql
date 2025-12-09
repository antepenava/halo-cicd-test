-- liquibase formatted sql
-- changeset HALODB:1764329262433 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_countries_cd_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_countries_cd_lmd_e.sql:null:9a8c176a65ce6063c3d7c662fd99b7c7c425fb5d:create

create index halodb.idx_whodd_c_countries_cd_lmd_e on
    halodb.whodd_c_countries_cd (
        last_modified_date,
        entity_id
    );

