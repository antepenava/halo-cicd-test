-- liquibase formatted sql
-- changeset HALODB:1764329218485 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_device_batch_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_device_batch_delete_log_session_id.sql:null:a6cdb8e77b8ddfbcef8f7b4dfb2338163c750ad3:create

create index halodb.idx_mpd_device_batch_delete_log_session_id on
    halodb.mpd_device_batch_delete_log (
        session_id
    );

