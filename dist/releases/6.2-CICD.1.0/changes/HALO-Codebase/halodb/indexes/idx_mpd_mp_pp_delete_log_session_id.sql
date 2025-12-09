-- liquibase formatted sql
-- changeset HALODB:1764329226706 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_pp_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_pp_delete_log_session_id.sql:null:ec534a8db8a4c199a1a731d508905974fbd82ce1:create

create index halodb.idx_mpd_mp_pp_delete_log_session_id on
    halodb.mpd_mp_pp_delete_log (
        session_id
    );

