-- liquibase formatted sql
-- changeset HALODB:1764329280708 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_crt_jp_generic_names_cd_whodd_crt_jp_new_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_crt_jp_generic_names_cd_whodd_crt_jp_new_version_id_e.sql:null:c0180feab7848aa11e64ca472382361c20b107fb:create

create index halodb.idx_whodd_crt_jp_generic_names_cd_whodd_crt_jp_new_version_id_e on
    halodb.whodd_crt_jp_generic_names_cd (
        whodd_crt_jp_new_version_id,
        entity_id
    );

