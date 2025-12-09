-- liquibase formatted sql
-- changeset HALODB:1764329231908 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_link_device_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_link_device_delete_log_deleted_timestamp.sql:null:6676dfda7723189991c9c094bdfaf63e03259c28:create

create index halodb.idx_mpd_pi_link_device_delete_log_deleted_timestamp on
    halodb.mpd_pi_link_device_delete_log (
        deleted_timestamp
    );

