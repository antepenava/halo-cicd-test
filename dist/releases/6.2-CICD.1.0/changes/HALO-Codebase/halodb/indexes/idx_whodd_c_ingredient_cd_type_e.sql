-- liquibase formatted sql
-- changeset HALODB:1764329266492 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_ingredient_cd_type_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_ingredient_cd_type_e.sql:null:b8699617f24a76fce2fa6fd0d471318c502ceb62:create

create index halodb.idx_whodd_c_ingredient_cd_type_e on
    halodb.whodd_c_ingredient_cd (
        cd_type,
        entity_id
    );

