-- liquibase formatted sql
-- changeset HALODB:1764329226519 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_pp_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_pp_delete_log_deleted_by.sql:null:28d7c8b0071f4868b31cb0fa5b203e5d7b8f4b4b:create

create index halodb.idx_mpd_mp_pp_delete_log_deleted_by on
    halodb.mpd_mp_pp_delete_log (
        deleted_by
    );

