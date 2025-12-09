-- liquibase formatted sql
-- changeset HALODB:1764329222709 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_group_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_group_delete_log_deleted_timestamp.sql:null:356567db0ad87ef5e980e046891031bc57506726:create

create index halodb.idx_mpd_mp_group_delete_log_deleted_timestamp on
    halodb.mpd_mp_group_delete_log (
        deleted_timestamp
    );

