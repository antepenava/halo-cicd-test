-- liquibase formatted sql
-- changeset HALODB:1764329238375 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sp_link_pi_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sp_link_pi_delete_log_session_id.sql:null:60f1d85655cf9f05466f32be8264e8d586a29e0f:create

create index halodb.idx_mpd_sp_link_pi_delete_log_session_id on
    halodb.mpd_sp_link_pi_delete_log (
        session_id
    );

