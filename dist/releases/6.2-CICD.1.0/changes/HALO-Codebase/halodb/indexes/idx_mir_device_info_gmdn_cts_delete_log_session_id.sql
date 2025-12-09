-- liquibase formatted sql
-- changeset HALODB:1764329208852 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_device_info_gmdn_cts_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_device_info_gmdn_cts_delete_log_session_id.sql:null:363b42b7f18fe8e613464376dc9d3c24b94505de:create

create index halodb.idx_mir_device_info_gmdn_cts_delete_log_session_id on
    halodb.mir_device_info_gmdn_cts_delete_log (
        session_id
    );

