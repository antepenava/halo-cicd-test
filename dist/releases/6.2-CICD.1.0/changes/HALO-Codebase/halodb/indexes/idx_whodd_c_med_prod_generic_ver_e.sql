-- liquibase formatted sql
-- changeset HALODB:1764329270209 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_med_prod_generic_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_med_prod_generic_ver_e.sql:null:b5cd4e178fc7a307e67455cea147d2db9d4f05a3:create

create index halodb.idx_whodd_c_med_prod_generic_ver_e on
    halodb.whodd_c_med_prod (
        generic,
        whodd_c_version_id,
        entity_id
    );

