-- liquibase formatted sql
-- changeset HALODB:1764329276389 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_thg_grp_atc_code_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_thg_grp_atc_code_ver_e.sql:null:99b2667da781fbea768f11f17fb5595b72109cef:create

create index halodb.idx_whodd_c_thg_grp_atc_code_ver_e on
    halodb.whodd_c_thg_grp (
        atc_code,
        whodd_c_version_id,
        entity_id
    );

