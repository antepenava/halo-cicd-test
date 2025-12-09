-- liquibase formatted sql
-- changeset HALODB:1764329225569 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_name_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_name_delete_log_deleted_timestamp.sql:null:58c2bad93ff0442da8b9bfbd2b048fc2df782522:create

create index halodb.idx_mpd_mp_name_delete_log_deleted_timestamp on
    halodb.mpd_mp_name_delete_log (
        deleted_timestamp
    );

