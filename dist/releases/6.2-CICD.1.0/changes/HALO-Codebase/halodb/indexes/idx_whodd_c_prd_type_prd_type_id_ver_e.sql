-- liquibase formatted sql
-- changeset HALODB:1764329273871 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_prd_type_prd_type_id_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_prd_type_prd_type_id_ver_e.sql:null:d9c1db04ea2437c896a49b918855b822aca0a901:create

create unique index halodb.idx_whodd_c_prd_type_prd_type_id_ver_e on
    halodb.whodd_c_prod_type (
        prd_type_id,
        whodd_c_version_id,
        entity_id
    );

