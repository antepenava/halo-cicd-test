-- liquibase formatted sql
-- changeset HALODB:1764329227157 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_pp_ing_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_pp_ing_delete_log_session_id.sql:null:1fedd1d985c664cb550d2692a8634cdccddf30ac:create

create index halodb.idx_mpd_mp_pp_ing_delete_log_session_id on
    halodb.mpd_mp_pp_ing_delete_log (
        session_id
    );

