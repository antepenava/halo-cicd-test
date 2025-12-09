-- liquibase formatted sql
-- changeset HALODB:1764329266355 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_ingredient_cd_ingredient_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_ingredient_cd_ingredient_id_e.sql:null:dc4e68cba3ed5b85029896495f209de26d8b2257:create

create index halodb.idx_whodd_c_ingredient_cd_ingredient_id_e on
    halodb.whodd_c_ingredient_cd (
        ingredient_id,
        entity_id
    );

