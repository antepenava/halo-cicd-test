-- liquibase formatted sql
-- changeset HALODB:1764329277134 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_thg_grp_off_atc_code_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_thg_grp_off_atc_code_ver_e.sql:null:270cf84feb8ea67c265c039831770d8808d08c1a:create

create index halodb.idx_whodd_c_thg_grp_off_atc_code_ver_e on
    halodb.whodd_c_thg_grp (
        off_atc_code,
        whodd_c_version_id,
        entity_id
    );

