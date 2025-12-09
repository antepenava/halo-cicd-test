-- liquibase formatted sql
-- changeset HALODB:1764329266221 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_ing_unit_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_ing_unit_ver_e.sql:null:d44c6c9bc4156c7308a5261c4cbd4a43068de981:create

create index halodb.idx_whodd_c_ing_unit_ver_e on
    halodb.whodd_c_ingredient (
        unit_id,
        whodd_c_version_id,
        entity_id
    );

