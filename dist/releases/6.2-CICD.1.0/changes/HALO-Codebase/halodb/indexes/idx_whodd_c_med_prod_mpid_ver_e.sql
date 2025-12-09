-- liquibase formatted sql
-- changeset HALODB:1764329270861 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_med_prod_mpid_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_med_prod_mpid_ver_e.sql:null:4a5159b8bafc1613a84b893f2c0264da6f4a6249:create

create unique index halodb.idx_whodd_c_med_prod_mpid_ver_e on
    halodb.whodd_c_med_prod (
        med_prod_id,
        whodd_c_version_id,
        entity_id
    );

