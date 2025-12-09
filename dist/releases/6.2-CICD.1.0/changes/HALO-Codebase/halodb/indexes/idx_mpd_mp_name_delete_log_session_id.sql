-- liquibase formatted sql
-- changeset HALODB:1764329225699 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_name_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_name_delete_log_session_id.sql:null:0496ce99cf0d4db422b9b10495771172ea6fae88:create

create index halodb.idx_mpd_mp_name_delete_log_session_id on
    halodb.mpd_mp_name_delete_log (
        session_id
    );

