-- liquibase formatted sql
-- changeset HALODB:1764329237666 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sp_link_mp_pp_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sp_link_mp_pp_delete_log_deleted_timestamp.sql:null:e9928f823c7d6bb57c0b56bcf11d56d8e05dc8c0:create

create index halodb.idx_mpd_sp_link_mp_pp_delete_log_deleted_timestamp on
    halodb.mpd_sp_link_mp_pp_delete_log (
        deleted_timestamp
    );

