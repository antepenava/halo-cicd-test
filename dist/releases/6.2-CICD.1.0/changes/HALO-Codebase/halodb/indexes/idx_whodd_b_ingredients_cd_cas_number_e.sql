-- liquibase formatted sql
-- changeset HALODB:1764329257355 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_ingredients_cd_cas_number_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_ingredients_cd_cas_number_e.sql:null:eb1b28fe38b995a796e96dc4c720a30a2a80a51e:create

create index halodb.idx_whodd_b_ingredients_cd_cas_number_e on
    halodb.whodd_b_ingredients_cd (
        cas_number,
        entity_id
    );

