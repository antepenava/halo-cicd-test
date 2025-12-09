-- liquibase formatted sql
-- changeset HALODB:1764329276809 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_thg_grp_id_mpid_atc_code_off_atc_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_thg_grp_id_mpid_atc_code_off_atc_ver_e.sql:null:ec74a2e7f5b4740ba92fb0c586e2c5d6296e2511:create

create unique index halodb.idx_whodd_c_thg_grp_id_mpid_atc_code_off_atc_ver_e on
    halodb.whodd_c_thg_grp (
        thg_grp_id,
        med_prod_id,
        atc_code,
        off_atc_code,
        whodd_c_version_id,
        entity_id
    );

