-- liquibase formatted sql
-- changeset HALODB:1764329283415 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_sdg_atc_pref_drn_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_sdg_atc_pref_drn_ver_e.sql:null:dc8be2caca48b15dca4b5d792032d1d10f34460e:create

create index halodb.idx_whodd_sdg_atc_pref_drn_ver_e on
    halodb.whodd_sdg_atc_preferred (
        drug_record_num,
        whodd_sdg_version_id,
        entity_id
    );

