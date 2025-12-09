-- liquibase formatted sql
-- changeset HALODB:1764329222834 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_group_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_group_delete_log_session_id.sql:null:22723f9249ee75ce969b8b93464469116d110099:create

create index halodb.idx_mpd_mp_group_delete_log_session_id on
    halodb.mpd_mp_group_delete_log (
        session_id
    );

