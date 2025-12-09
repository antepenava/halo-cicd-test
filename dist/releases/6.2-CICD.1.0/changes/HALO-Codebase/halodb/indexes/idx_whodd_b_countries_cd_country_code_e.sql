-- liquibase formatted sql
-- changeset HALODB:1764329255074 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_countries_cd_country_code_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_countries_cd_country_code_e.sql:null:3ce6e3668430d9aa410ee1a6a5770eb13531ccd3:create

create index halodb.idx_whodd_b_countries_cd_country_code_e on
    halodb.whodd_b_countries_cd (
        country_code,
        entity_id
    );

