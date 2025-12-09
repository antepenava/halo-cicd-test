-- liquibase formatted sql
-- changeset HALODB:1764329256801 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_dsrc_cntry_code_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_dsrc_cntry_code_ver_e.sql:null:32ee94ad85b7adbdc2ea40cb7ddfefebcf069b0d:create

create index halodb.idx_whodd_b_dsrc_cntry_code_ver_e on
    halodb.whodd_b_dsource (
        country_code,
        whodd_b_version_id,
        entity_id
    );

