-- liquibase formatted sql
-- changeset HALODB:1764329283346 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_sdg_atc_pref_drn_s1_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_sdg_atc_pref_drn_s1_ver_e.sql:null:7fac01bf90d842e8cd7b5c1c421a27de9fcd7bda:create

create index halodb.idx_whodd_sdg_atc_pref_drn_s1_ver_e on
    halodb.whodd_sdg_atc_preferred (
        drug_record_num,
        seq_num1,
        whodd_sdg_version_id,
        entity_id
    );

