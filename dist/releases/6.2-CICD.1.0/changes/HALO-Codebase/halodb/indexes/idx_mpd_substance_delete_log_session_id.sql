-- liquibase formatted sql
-- changeset HALODB:1764329244247 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_delete_log_session_id.sql:null:d38077b43b377c8b2cc12099e4598440acdc51e0:create

create index halodb.idx_mpd_substance_delete_log_session_id on
    halodb.mpd_substance_delete_log (
        session_id
    );

