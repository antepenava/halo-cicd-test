-- liquibase formatted sql
-- changeset HALODB:1764329224623 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_mpid_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_mpid_delete_log_deleted_by.sql:null:2fb38de1e2e027c5cc6ee7b7dd0bd54e4be254f2:create

create index halodb.idx_mpd_mp_mpid_delete_log_deleted_by on
    halodb.mpd_mp_mpid_delete_log (
        deleted_by
    );

