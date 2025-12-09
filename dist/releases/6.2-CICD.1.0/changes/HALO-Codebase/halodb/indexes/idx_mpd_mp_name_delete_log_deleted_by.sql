-- liquibase formatted sql
-- changeset HALODB:1764329225442 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_name_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_name_delete_log_deleted_by.sql:null:5c73066734f7e3e465a45c535dacd3808df63269:create

create index halodb.idx_mpd_mp_name_delete_log_deleted_by on
    halodb.mpd_mp_name_delete_log (
        deleted_by
    );

