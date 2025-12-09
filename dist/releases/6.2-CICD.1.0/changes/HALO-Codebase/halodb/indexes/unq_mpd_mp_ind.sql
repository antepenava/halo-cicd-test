-- liquibase formatted sql
-- changeset HALODB:1764329288202 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\unq_mpd_mp_ind.sql
-- sqlcl_snapshot src/database/halodb/indexes/unq_mpd_mp_ind.sql:null:00d037556810fae682b8bf2f10d3979b62525cd9:create

create unique index halodb.unq_mpd_mp_ind on
    halodb.mpd_mp_ind (
        mpd_mp_id,
        meddra_version,
        meddra_level,
        meddra_code,
        entity_id
    );

