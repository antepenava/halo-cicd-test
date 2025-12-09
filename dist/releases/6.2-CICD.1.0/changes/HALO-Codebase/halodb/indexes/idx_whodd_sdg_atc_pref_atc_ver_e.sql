-- liquibase formatted sql
-- changeset HALODB:1764329283138 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_sdg_atc_pref_atc_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_sdg_atc_pref_atc_ver_e.sql:null:baabcff3f7755b75a3a497de30d03c797508af4a:create

create index halodb.idx_whodd_sdg_atc_pref_atc_ver_e on
    halodb.whodd_sdg_atc_preferred (
        atc_lx_id,
        whodd_sdg_version_id,
        entity_id
    );

