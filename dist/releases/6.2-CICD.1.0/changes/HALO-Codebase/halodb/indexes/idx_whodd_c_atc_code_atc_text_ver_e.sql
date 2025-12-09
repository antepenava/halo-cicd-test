-- liquibase formatted sql
-- changeset HALODB:1764329262070 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_atc_code_atc_text_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_atc_code_atc_text_ver_e.sql:null:39f51e458feec86685e9ed67829e62e32a8a1ea4:create

create index halodb.idx_whodd_c_atc_code_atc_text_ver_e on
    halodb.whodd_c_atc (
        atc_text,
        whodd_c_version_id,
        entity_id
    );

