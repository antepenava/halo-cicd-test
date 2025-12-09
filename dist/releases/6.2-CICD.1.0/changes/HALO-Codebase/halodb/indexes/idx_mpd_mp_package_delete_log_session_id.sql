-- liquibase formatted sql
-- changeset HALODB:1764329226159 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_package_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_package_delete_log_session_id.sql:null:fa956115fdd73b5a1de75d02fdc5e357ece58375:create

create index halodb.idx_mpd_mp_package_delete_log_session_id on
    halodb.mpd_mp_package_delete_log (
        session_id
    );

