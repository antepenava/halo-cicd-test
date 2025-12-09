-- liquibase formatted sql
-- changeset HALODB:1764329227782 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_pp_phpid_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_pp_phpid_delete_log_deleted_timestamp.sql:null:96ba72eb3ecc9ed12ef53458172a097328147ecd:create

create index halodb.idx_mpd_mp_pp_phpid_delete_log_deleted_timestamp on
    halodb.mpd_mp_pp_phpid_delete_log (
        deleted_timestamp
    );

