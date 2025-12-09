-- liquibase formatted sql
-- changeset HALODB:1764329280149 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_crt_jp_atc_drug_code_atc_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_crt_jp_atc_drug_code_atc_ver_e.sql:null:e79b1c7ae3dc27edaeedcb102530e9a80f532f7b:create

create unique index halodb.idx_whodd_crt_jp_atc_drug_code_atc_ver_e on
    halodb.whodd_crt_jp_atc (
        drug_code,
        atc_code,
        whodd_crt_jp_version_id,
        entity_id
    );

