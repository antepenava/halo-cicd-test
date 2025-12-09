-- liquibase formatted sql
-- changeset HALODB:1764329268108 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_link_korea_version_vernum_lang_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_link_korea_version_vernum_lang_e.sql:null:a76e26e082e9195ac4604798d244f357f695d527:create

create unique index halodb.idx_whodd_c_link_korea_version_vernum_lang_e on
    halodb.whodd_c_link_korea_version (
        version_date_number,
        entity_id
    );

