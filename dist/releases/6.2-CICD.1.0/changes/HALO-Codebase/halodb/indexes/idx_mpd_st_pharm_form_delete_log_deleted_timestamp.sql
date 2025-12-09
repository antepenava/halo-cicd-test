-- liquibase formatted sql
-- changeset HALODB:1764329241938 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_st_pharm_form_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_st_pharm_form_delete_log_deleted_timestamp.sql:null:7b81abe29043d6ec346f004d1469cc0f60a0f0c3:create

create index halodb.idx_mpd_st_pharm_form_delete_log_deleted_timestamp on
    halodb.mpd_st_pharm_form_delete_log (
        deleted_timestamp
    );

