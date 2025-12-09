-- liquibase formatted sql
-- changeset HALODB:1764329271300 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_med_prod_src_cntry_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_med_prod_src_cntry_ver_e.sql:null:59eb85d517654bfa8ed0b4fdbefc6cf3463e4f76:create

create index halodb.idx_whodd_c_med_prod_src_cntry_ver_e on
    halodb.whodd_c_med_prod (
        source_country,
        whodd_c_version_id,
        entity_id
    );

