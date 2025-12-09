-- liquibase formatted sql
-- changeset HALODB:1764329219191 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_device_devid_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_device_devid_delete_log_entity_id.sql:null:2d30d56e45af0cace726596e44c69e56bfaff4b1:create

create index halodb.idx_mpd_device_devid_delete_log_entity_id on
    halodb.mpd_device_devid_delete_log (
        entity_id
    );

