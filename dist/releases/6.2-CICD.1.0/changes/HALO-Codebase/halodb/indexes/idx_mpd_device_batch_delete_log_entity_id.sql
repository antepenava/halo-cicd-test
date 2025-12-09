-- liquibase formatted sql
-- changeset HALODB:1764329218413 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_device_batch_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_device_batch_delete_log_entity_id.sql:null:ceb2663fa3d1671d232cfeac272188240fe2ebbb:create

create index halodb.idx_mpd_device_batch_delete_log_entity_id on
    halodb.mpd_device_batch_delete_log (
        entity_id
    );

