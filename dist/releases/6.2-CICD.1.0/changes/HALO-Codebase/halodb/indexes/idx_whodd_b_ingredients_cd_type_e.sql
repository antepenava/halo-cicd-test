-- liquibase formatted sql
-- changeset HALODB:1764329257576 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_ingredients_cd_type_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_ingredients_cd_type_e.sql:null:32a65371f8264766d374f0e122c0b5214455fb6c:create

create index halodb.idx_whodd_b_ingredients_cd_type_e on
    halodb.whodd_b_ingredients_cd (
        cd_type,
        entity_id
    );

