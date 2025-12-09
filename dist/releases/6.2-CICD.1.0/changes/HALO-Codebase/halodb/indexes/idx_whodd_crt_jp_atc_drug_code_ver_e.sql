-- liquibase formatted sql
-- changeset HALODB:1764329280236 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_crt_jp_atc_drug_code_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_crt_jp_atc_drug_code_ver_e.sql:null:72985dd44ae171239c9b5cbd59440f99b83449ed:create

create index halodb.idx_whodd_crt_jp_atc_drug_code_ver_e on
    halodb.whodd_crt_jp_atc (
        drug_code,
        whodd_crt_jp_version_id,
        entity_id
    );

