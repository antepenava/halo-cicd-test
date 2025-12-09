-- liquibase formatted sql
-- changeset HALODB:1764329244533 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_group_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_group_delete_log_deleted_timestamp.sql:null:745c7b4a541d48c9bacd790f15e55083061e998a:create

create index halodb.idx_mpd_substance_group_delete_log_deleted_timestamp on
    halodb.mpd_substance_group_delete_log (
        deleted_timestamp
    );

