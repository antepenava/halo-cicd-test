-- liquibase formatted sql
-- changeset HALODB:1764329227663 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_pp_phpid_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_pp_phpid_delete_log_deleted_by.sql:null:c10c54608b5c7674859b1bee6049ee156c0393f1:create

create index halodb.idx_mpd_mp_pp_phpid_delete_log_deleted_by on
    halodb.mpd_mp_pp_phpid_delete_log (
        deleted_by
    );

