-- liquibase formatted sql
-- changeset HALODB:1764329256906 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_dsrc_ref_code_cntry_code_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_dsrc_ref_code_cntry_code_ver_e.sql:null:5ee927810a97a08bcdecb7407931c30ebf6a6dd2:create

create unique index halodb.idx_whodd_b_dsrc_ref_code_cntry_code_ver_e on
    halodb.whodd_b_dsource (
        reference_code,
        country_code,
        whodd_b_version_id,
        entity_id
    );

