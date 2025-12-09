-- liquibase formatted sql
-- changeset HALODB:1764329240911 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_st_atc_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_st_atc_delete_log_deleted_timestamp.sql:null:4d6d7788676549bba021076e7f731d950768dd5f:create

create index halodb.idx_mpd_st_atc_delete_log_deleted_timestamp on
    halodb.mpd_st_atc_delete_log (
        deleted_timestamp
    );

