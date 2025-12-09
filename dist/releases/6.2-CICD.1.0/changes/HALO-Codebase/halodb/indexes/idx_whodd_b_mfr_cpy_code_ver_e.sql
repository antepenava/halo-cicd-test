-- liquibase formatted sql
-- changeset HALODB:1764329260203 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_mfr_cpy_code_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_mfr_cpy_code_ver_e.sql:null:7790f8bcf8ce89b56c3f6f92b83e6d08b066d5a3:create

create index halodb.idx_whodd_b_mfr_cpy_code_ver_e on
    halodb.whodd_b_manufacturers (
        company_code,
        whodd_b_version_id,
        entity_id
    );

