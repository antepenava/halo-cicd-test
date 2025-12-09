-- liquibase formatted sql
-- changeset HALODB:1764329226051 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_package_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_package_delete_log_deleted_timestamp.sql:null:577fdfacfde4971bae1017905918d3b3903d0f2f:create

create index halodb.idx_mpd_mp_package_delete_log_deleted_timestamp on
    halodb.mpd_mp_package_delete_log (
        deleted_timestamp
    );

