-- liquibase formatted sql
-- changeset HALODB:1764329260074 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_mfr_cpy_code_name_cntry_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_mfr_cpy_code_name_cntry_ver_e.sql:null:6b4d6ddf8cdf10eb84015358ec04b921d8f20efe:create

create unique index halodb.idx_whodd_b_mfr_cpy_code_name_cntry_ver_e on
    halodb.whodd_b_manufacturers (
        company_code,
        name,
        country_code,
        whodd_b_version_id,
        entity_id
    );

