-- liquibase formatted sql
-- changeset HALODB:1764329262321 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_countries_cd_country_code_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_countries_cd_country_code_e.sql:null:5972dd80b82072d25d16f0fdcca6bfe1e13a3651:create

create index halodb.idx_whodd_c_countries_cd_country_code_e on
    halodb.whodd_c_countries_cd (
        country_code,
        entity_id
    );

