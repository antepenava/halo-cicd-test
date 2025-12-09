-- liquibase formatted sql
-- changeset HALODB:1764329225993 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_package_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_package_delete_log_deleted_rowid.sql:null:002aba523ef53111aa4f70483f905c8890ada4fb:create

create index halodb.idx_mpd_mp_package_delete_log_deleted_rowid on
    halodb.mpd_mp_package_delete_log (
        deleted_rowid
    );

