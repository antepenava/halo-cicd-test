-- liquibase formatted sql
-- changeset HALODB:1764329221216 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_message_result_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_message_result_delete_log_deleted_rowid.sql:null:0d1193ddd217e28a659aa726a5ddeb34bfda75ea:create

create index halodb.idx_mpd_message_result_delete_log_deleted_rowid on
    halodb.mpd_message_result_delete_log (
        deleted_rowid
    );

