-- liquibase formatted sql
-- changeset HALODB:1764329278914 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_unit_x_id_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_unit_x_id_ver_e.sql:null:7a1bbd0625aab49bd812a744013751b59b6f9ae1:create

create unique index halodb.idx_whodd_c_unit_x_id_ver_e on
    halodb.whodd_c_unit_x (
        unit_id,
        whodd_c_version_id,
        entity_id
    );

