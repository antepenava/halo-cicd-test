-- liquibase formatted sql
-- changeset HALODB:1764329224751 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_mpid_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_mpid_delete_log_deleted_timestamp.sql:null:d5993386d99c44015fcaffe56211e9a264814a86:create

create index halodb.idx_mpd_mp_mpid_delete_log_deleted_timestamp on
    halodb.mpd_mp_mpid_delete_log (
        deleted_timestamp
    );

