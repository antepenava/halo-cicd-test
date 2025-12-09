-- liquibase formatted sql
-- changeset HALODB:1764329233831 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_mp_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_mp_id.sql:null:23a14d482e58eebc46eeec27d6fe1bbc34282b41:create

create index halodb.idx_mpd_pi_mp_id on
    halodb.mpd_pi (
        mpd_mp_id
    );

