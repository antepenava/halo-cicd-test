-- liquibase formatted sql
-- changeset HALODB:1764329232580 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_link_mp_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_link_mp_delete_log_session_id.sql:null:9c9c14bf929b2a0d652df8be2d1ae104d25beef1:create

create index halodb.idx_mpd_pi_link_mp_delete_log_session_id on
    halodb.mpd_pi_link_mp_delete_log (
        session_id
    );

