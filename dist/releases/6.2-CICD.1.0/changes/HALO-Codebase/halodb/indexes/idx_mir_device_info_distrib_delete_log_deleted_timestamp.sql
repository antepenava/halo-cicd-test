-- liquibase formatted sql
-- changeset HALODB:1764329208160 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_device_info_distrib_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_device_info_distrib_delete_log_deleted_timestamp.sql:null:3a0a1eb0512fa2130b4d169d076332baee5fd5e6:create

create index halodb.idx_mir_device_info_distrib_delete_log_deleted_timestamp on
    halodb.mir_device_info_distrib_delete_log (
        deleted_timestamp
    );

