-- liquibase formatted sql
-- changeset HALODB:1764329222297 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_delete_log_deleted_by.sql:null:7dfe26fdac0f0e40ac68ead4256d33107711c33b:create

create index halodb.idx_mpd_mp_delete_log_deleted_by on
    halodb.mpd_mp_delete_log (
        deleted_by
    );

