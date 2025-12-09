-- liquibase formatted sql
-- changeset HALODB:1764329262543 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_countries_cd_type_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_countries_cd_type_e.sql:null:ef32cbc0eca0a8da79a41d1aca0cae777aa422cb:create

create index halodb.idx_whodd_c_countries_cd_type_e on
    halodb.whodd_c_countries_cd (
        cd_type,
        entity_id
    );

