-- liquibase formatted sql
-- changeset HALODB:1764329262616 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_countries_cd_whodd_c_new_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_countries_cd_whodd_c_new_version_id_e.sql:null:e5d6d80f7f47e8c81ce4d72a9f15fc567dc79667:create

create index halodb.idx_whodd_c_countries_cd_whodd_c_new_version_id_e on
    halodb.whodd_c_countries_cd (
        whodd_c_new_version_id,
        entity_id
    );

