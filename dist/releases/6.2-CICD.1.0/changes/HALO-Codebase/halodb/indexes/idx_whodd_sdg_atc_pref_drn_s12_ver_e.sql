-- liquibase formatted sql
-- changeset HALODB:1764329283278 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_sdg_atc_pref_drn_s12_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_sdg_atc_pref_drn_s12_ver_e.sql:null:984776a04474ca2b7aa1ab991b0a93849b645973:create

create index halodb.idx_whodd_sdg_atc_pref_drn_s12_ver_e on
    halodb.whodd_sdg_atc_preferred (
        drug_record_num,
        seq_num1,
        seq_num2,
        whodd_sdg_version_id,
        entity_id
    );

