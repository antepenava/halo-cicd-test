-- liquibase formatted sql
-- changeset HALODB:1764329232850 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_link_mp_mpd_pi_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_link_mp_mpd_pi_id.sql:null:c63149e7bb26857d629e9ede8760f055bb340377:create

create index halodb.idx_mpd_pi_link_mp_mpd_pi_id on
    halodb.mpd_pi_link_mp (
        mpd_pi_id
    );

