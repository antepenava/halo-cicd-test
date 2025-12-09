-- liquibase formatted sql
-- changeset HALODB:1764329240855 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_st_atc_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_st_atc_delete_log_deleted_rowid.sql:null:ce7286e8a6fe7bee59ba9f88f96b071d382adec5:create

create index halodb.idx_mpd_st_atc_delete_log_deleted_rowid on
    halodb.mpd_st_atc_delete_log (
        deleted_rowid
    );

