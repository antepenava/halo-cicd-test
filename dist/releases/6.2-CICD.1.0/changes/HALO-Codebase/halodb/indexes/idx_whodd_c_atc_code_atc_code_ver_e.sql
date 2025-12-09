-- liquibase formatted sql
-- changeset HALODB:1764329262007 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_atc_code_atc_code_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_atc_code_atc_code_ver_e.sql:null:ffcf38ddf0c2f1151baa3c33a2017f74043fa757:create

create unique index halodb.idx_whodd_c_atc_code_atc_code_ver_e on
    halodb.whodd_c_atc (
        atc_code,
        whodd_c_version_id,
        entity_id
    );

