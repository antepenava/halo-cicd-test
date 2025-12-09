-- liquibase formatted sql
-- changeset HALODB:1764329240794 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_st_atc_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_st_atc_delete_log_deleted_by.sql:null:ea064e0bea628ee5b645e921d95a56d2b4fe27fc:create

create index halodb.idx_mpd_st_atc_delete_log_deleted_by on
    halodb.mpd_st_atc_delete_log (
        deleted_by
    );

