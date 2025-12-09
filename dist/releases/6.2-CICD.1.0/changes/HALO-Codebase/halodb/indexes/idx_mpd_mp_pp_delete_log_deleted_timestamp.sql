-- liquibase formatted sql
-- changeset HALODB:1764329226606 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_pp_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_pp_delete_log_deleted_timestamp.sql:null:f2d8d73e649ce8c43ac46b16139372a7eeefa730:create

create index halodb.idx_mpd_mp_pp_delete_log_deleted_timestamp on
    halodb.mpd_mp_pp_delete_log (
        deleted_timestamp
    );

