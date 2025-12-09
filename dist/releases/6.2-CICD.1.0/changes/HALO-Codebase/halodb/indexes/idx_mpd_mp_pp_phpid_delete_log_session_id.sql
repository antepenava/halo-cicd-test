-- liquibase formatted sql
-- changeset HALODB:1764329227885 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_pp_phpid_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_pp_phpid_delete_log_session_id.sql:null:151971cc9ad0ef78d9b7f948163c24710d7a2d70:create

create index halodb.idx_mpd_mp_pp_phpid_delete_log_session_id on
    halodb.mpd_mp_pp_phpid_delete_log (
        session_id
    );

