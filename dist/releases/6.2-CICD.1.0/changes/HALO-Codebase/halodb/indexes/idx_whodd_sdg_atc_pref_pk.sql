-- liquibase formatted sql
-- changeset HALODB:1764329283541 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_sdg_atc_pref_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_sdg_atc_pref_pk.sql:null:34c749999a2159732fe84fd641d16c449e819b81:create

create unique index halodb.idx_whodd_sdg_atc_pref_pk on
    halodb.whodd_sdg_atc_preferred (
        whodd_sdg_atc_preferred_id
    );

