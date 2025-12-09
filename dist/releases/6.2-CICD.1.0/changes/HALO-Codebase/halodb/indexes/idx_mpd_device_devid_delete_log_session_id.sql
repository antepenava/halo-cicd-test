-- liquibase formatted sql
-- changeset HALODB:1764329219256 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_device_devid_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_device_devid_delete_log_session_id.sql:null:0adc4cb1e4ba7449e506319e4f80390ecd8de61e:create

create index halodb.idx_mpd_device_devid_delete_log_session_id on
    halodb.mpd_device_devid_delete_log (
        session_id
    );

