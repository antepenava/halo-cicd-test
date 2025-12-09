-- liquibase formatted sql
-- changeset HALODB:1764329266424 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_ingredient_cd_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_ingredient_cd_lmd_e.sql:null:7a5eb6f7d6a842df45a17e30b25ae6c2eae04a4e:create

create index halodb.idx_whodd_c_ingredient_cd_lmd_e on
    halodb.whodd_c_ingredient_cd (
        last_modified_date,
        entity_id
    );

