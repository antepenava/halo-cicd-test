-- liquibase formatted sql
-- changeset HALODB:1764329266558 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_ingredient_cd_whodd_c_new_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_ingredient_cd_whodd_c_new_version_id_e.sql:null:463b1aa1afdae8b24e01faf422c2b738f439d8e3:create

create index halodb.idx_whodd_c_ingredient_cd_whodd_c_new_version_id_e on
    halodb.whodd_c_ingredient_cd (
        whodd_c_new_version_id,
        entity_id
    );

