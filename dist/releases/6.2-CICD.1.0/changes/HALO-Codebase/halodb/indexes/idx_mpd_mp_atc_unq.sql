-- liquibase formatted sql
-- changeset HALODB:1764329222238 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_atc_unq.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_atc_unq.sql:null:3340923da1bc7c9519723a1421e19b9a75e07d03:create

create unique index halodb.idx_mpd_mp_atc_unq on
    halodb.mpd_mp_atc (
        mpd_mp_id,
        atc_code
    );

