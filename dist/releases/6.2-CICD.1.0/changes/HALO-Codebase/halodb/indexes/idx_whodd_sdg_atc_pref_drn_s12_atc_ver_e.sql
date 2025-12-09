-- liquibase formatted sql
-- changeset HALODB:1764329283208 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_sdg_atc_pref_drn_s12_atc_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_sdg_atc_pref_drn_s12_atc_ver_e.sql:null:b8b972fc873c6632b05e09a36c935e4fd3870b66:create

create unique index halodb.idx_whodd_sdg_atc_pref_drn_s12_atc_ver_e on
    halodb.whodd_sdg_atc_preferred (
        drug_record_num,
        seq_num1,
        seq_num2,
        atc_lx_id,
        whodd_sdg_version_id,
        entity_id
    );

