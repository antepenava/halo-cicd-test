-- liquibase formatted sql
-- changeset HALODB:1764329280762 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_crt_jp_generic_names_cd_whodd_crt_jp_old_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_crt_jp_generic_names_cd_whodd_crt_jp_old_version_id_e.sql:null:c355336c81820c5ad1f409cd0a7063c0a780baff:create

create index halodb.idx_whodd_crt_jp_generic_names_cd_whodd_crt_jp_old_version_id_e on
    halodb.whodd_crt_jp_generic_names_cd (
        whodd_crt_jp_old_version_id,
        entity_id
    );

