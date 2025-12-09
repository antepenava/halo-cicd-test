-- liquibase formatted sql
-- changeset HALODB:1764329235292 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sci_ing_grp_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sci_ing_grp_delete_log_session_id.sql:null:87991eeb78bafb6f4b6a8fec34e0859af2b32f3f:create

create index halodb.idx_mpd_sci_ing_grp_delete_log_session_id on
    halodb.mpd_sci_ing_grp_delete_log (
        session_id
    );

