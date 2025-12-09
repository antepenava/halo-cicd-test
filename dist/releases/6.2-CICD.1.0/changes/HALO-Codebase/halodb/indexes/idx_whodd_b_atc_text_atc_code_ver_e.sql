-- liquibase formatted sql
-- changeset HALODB:1764329254241 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_atc_text_atc_code_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_atc_text_atc_code_ver_e.sql:null:fa106898125c0bdd5bd6cfa9505697add9d7c8a6:create

create unique index halodb.idx_whodd_b_atc_text_atc_code_ver_e on
    halodb.whodd_b_atc_text (
        atc_code,
        whodd_b_version_id,
        entity_id
    );

