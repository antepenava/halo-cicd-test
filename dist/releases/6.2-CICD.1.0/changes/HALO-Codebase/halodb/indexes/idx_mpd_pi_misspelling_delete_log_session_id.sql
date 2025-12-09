-- liquibase formatted sql
-- changeset HALODB:1764329233178 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_misspelling_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_misspelling_delete_log_session_id.sql:null:3bf60e49870efe38237474b8bf4ec210e0daae73:create

create index halodb.idx_mpd_pi_misspelling_delete_log_session_id on
    halodb.mpd_pi_misspelling_delete_log (
        session_id
    );

