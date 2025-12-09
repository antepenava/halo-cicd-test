-- liquibase formatted sql
-- changeset HALODB:1764329225937 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_package_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_package_delete_log_deleted_by.sql:null:249b26ed5ba38c1c6bc01529a826afb4cd9a6f0e:create

create index halodb.idx_mpd_mp_package_delete_log_deleted_by on
    halodb.mpd_mp_package_delete_log (
        deleted_by
    );

