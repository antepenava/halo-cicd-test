-- liquibase formatted sql
-- changeset HALODB:1764329280969 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_crt_jp_generic_names_generic_name_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_crt_jp_generic_names_generic_name_ver_e.sql:null:1daaccbde5b62066d97ec56099b71ddec5eb693b:create

create index halodb.idx_whodd_crt_jp_generic_names_generic_name_ver_e on
    halodb.whodd_crt_jp_generic_names (
        generic_name,
        whodd_crt_jp_version_id,
        entity_id
    );

