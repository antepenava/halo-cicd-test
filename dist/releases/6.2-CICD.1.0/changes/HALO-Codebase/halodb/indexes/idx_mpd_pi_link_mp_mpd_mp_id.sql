-- liquibase formatted sql
-- changeset HALODB:1764329232787 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_link_mp_mpd_mp_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_link_mp_mpd_mp_id.sql:null:31a72ddad9a7899c93f4445c5d75b07174cc7a19:create

create index halodb.idx_mpd_pi_link_mp_mpd_mp_id on
    halodb.mpd_pi_link_mp (
        mpd_mp_id
    );

