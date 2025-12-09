-- liquibase formatted sql
-- changeset HALODB:1764329260140 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_mfr_cpy_code_name_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_mfr_cpy_code_name_ver_e.sql:null:d38c348da9c17e4d7c0997e8b14b5b6010c3ae00:create

create index halodb.idx_whodd_b_mfr_cpy_code_name_ver_e on
    halodb.whodd_b_manufacturers (
        company_code,
        name,
        whodd_b_version_id,
        entity_id
    );

