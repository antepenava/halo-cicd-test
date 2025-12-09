-- liquibase formatted sql
-- changeset HALODB:1764329266152 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_ing_subid_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_ing_subid_ver_e.sql:null:30d2c66096f1990d69dc3e8b17db30667f151163:create

create index halodb.idx_whodd_c_ing_subid_ver_e on
    halodb.whodd_c_ingredient (
        substance_id,
        whodd_c_version_id,
        entity_id
    );

