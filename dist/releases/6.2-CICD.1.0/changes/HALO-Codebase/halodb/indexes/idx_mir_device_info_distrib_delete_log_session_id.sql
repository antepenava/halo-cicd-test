-- liquibase formatted sql
-- changeset HALODB:1764329208297 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_device_info_distrib_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_device_info_distrib_delete_log_session_id.sql:null:4ca4165c558b332d64a58af34a13b2fd6f9c0f02:create

create index halodb.idx_mir_device_info_distrib_delete_log_session_id on
    halodb.mir_device_info_distrib_delete_log (
        session_id
    );

