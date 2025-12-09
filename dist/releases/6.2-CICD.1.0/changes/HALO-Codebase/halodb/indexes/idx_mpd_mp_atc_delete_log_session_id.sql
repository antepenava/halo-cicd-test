-- liquibase formatted sql
-- changeset HALODB:1764329221984 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_atc_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_atc_delete_log_session_id.sql:null:836385b20af03c2ee0b8f33db147111807e23384:create

create index halodb.idx_mpd_mp_atc_delete_log_session_id on
    halodb.mpd_mp_atc_delete_log (
        session_id
    );

