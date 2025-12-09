-- liquibase formatted sql
-- changeset HALODB:1764329237795 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sp_link_mp_pp_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sp_link_mp_pp_delete_log_session_id.sql:null:b940fc0555ddcf6ff132f18b107d8f1c422b36aa:create

create index halodb.idx_mpd_sp_link_mp_pp_delete_log_session_id on
    halodb.mpd_sp_link_mp_pp_delete_log (
        session_id
    );

