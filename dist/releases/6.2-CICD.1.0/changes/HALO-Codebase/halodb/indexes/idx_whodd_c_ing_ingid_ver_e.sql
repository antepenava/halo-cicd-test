-- liquibase formatted sql
-- changeset HALODB:1764329265684 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_ing_ingid_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_ing_ingid_ver_e.sql:null:27fa1e17e41f2ee2576304585ddfeecaaca1d3ba:create

create unique index halodb.idx_whodd_c_ing_ingid_ver_e on
    halodb.whodd_c_ingredient (
        ingredient_id,
        whodd_c_version_id,
        entity_id
    );

