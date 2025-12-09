-- liquibase formatted sql
-- changeset HALODB:1764329224159 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_license_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_license_delete_log_session_id.sql:null:19e7a1690313f9e8f5851116531f7218e245a68c:create

create index halodb.idx_mpd_mp_license_delete_log_session_id on
    halodb.mpd_mp_license_delete_log (
        session_id
    );

