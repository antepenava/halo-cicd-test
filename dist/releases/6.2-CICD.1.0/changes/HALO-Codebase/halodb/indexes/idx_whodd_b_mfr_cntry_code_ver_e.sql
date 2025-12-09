-- liquibase formatted sql
-- changeset HALODB:1764329260009 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_mfr_cntry_code_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_mfr_cntry_code_ver_e.sql:null:91384ce8749fec63802e7624a35e302c90c0a54b:create

create index halodb.idx_whodd_b_mfr_cntry_code_ver_e on
    halodb.whodd_b_manufacturers (
        country_code,
        whodd_b_version_id,
        entity_id
    );

