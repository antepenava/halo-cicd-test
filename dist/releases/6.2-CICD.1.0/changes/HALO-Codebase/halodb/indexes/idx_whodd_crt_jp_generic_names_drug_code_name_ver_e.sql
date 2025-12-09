-- liquibase formatted sql
-- changeset HALODB:1764329280827 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_crt_jp_generic_names_drug_code_name_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_crt_jp_generic_names_drug_code_name_ver_e.sql:null:cbf4dfa521427d46ed7d1a46e1f043ab8143901c:create

create unique index halodb.idx_whodd_crt_jp_generic_names_drug_code_name_ver_e on
    halodb.whodd_crt_jp_generic_names (
        drug_code,
        generic_name,
        whodd_crt_jp_version_id,
        entity_id
    );

