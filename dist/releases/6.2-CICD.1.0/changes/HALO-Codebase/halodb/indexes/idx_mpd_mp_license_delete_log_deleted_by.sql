-- liquibase formatted sql
-- changeset HALODB:1764329223878 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_license_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_license_delete_log_deleted_by.sql:null:b755eaee80c2ffaad368aab211c667e7e81cd47e:create

create index halodb.idx_mpd_mp_license_delete_log_deleted_by on
    halodb.mpd_mp_license_delete_log (
        deleted_by
    );

