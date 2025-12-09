-- liquibase formatted sql
-- changeset HALODB:1764329280891 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_crt_jp_generic_names_drug_code_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_crt_jp_generic_names_drug_code_ver_e.sql:null:069cb21a4331a08d023435c61c8487a521e48bbf:create

create index halodb.idx_whodd_crt_jp_generic_names_drug_code_ver_e on
    halodb.whodd_crt_jp_generic_names (
        drug_code,
        whodd_crt_jp_version_id,
        entity_id
    );

