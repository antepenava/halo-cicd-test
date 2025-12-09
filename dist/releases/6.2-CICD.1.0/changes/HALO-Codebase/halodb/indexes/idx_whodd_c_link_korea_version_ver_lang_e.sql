-- liquibase formatted sql
-- changeset HALODB:1764329268037 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_link_korea_version_ver_lang_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_link_korea_version_ver_lang_e.sql:null:3df4cc69fac6f964677a8aa79b1e9736c521d382:create

create unique index halodb.idx_whodd_c_link_korea_version_ver_lang_e on
    halodb.whodd_c_link_korea_version (
        version,
        entity_id
    );

