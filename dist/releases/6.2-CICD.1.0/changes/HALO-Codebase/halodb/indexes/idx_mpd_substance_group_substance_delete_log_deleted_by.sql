-- liquibase formatted sql
-- changeset HALODB:1764329244707 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_group_substance_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_group_substance_delete_log_deleted_by.sql:null:90f67016c4e97c5c0a3b3b08b1a663ef196b738c:create

create index halodb.idx_mpd_substance_group_substance_delete_log_deleted_by on
    halodb.mpd_substance_group_substance_delete_log (
        deleted_by
    );

