-- liquibase formatted sql
-- changeset HALODB:1764329280584 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_crt_jp_generic_names_cd_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_crt_jp_generic_names_cd_lmd_e.sql:null:27d933f16b69e6ce79470f1afc183e08a9f47b09:create

create index halodb.idx_whodd_crt_jp_generic_names_cd_lmd_e on
    halodb.whodd_crt_jp_generic_names_cd (
        last_modified_date,
        entity_id
    );

