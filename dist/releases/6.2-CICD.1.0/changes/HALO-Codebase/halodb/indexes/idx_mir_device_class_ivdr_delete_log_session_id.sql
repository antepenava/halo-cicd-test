-- liquibase formatted sql
-- changeset HALODB:1764329207089 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_device_class_ivdr_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_device_class_ivdr_delete_log_session_id.sql:null:6918b90c9f372f8e0742568a98f2a7b5b74740d6:create

create index halodb.idx_mir_device_class_ivdr_delete_log_session_id on
    halodb.mir_device_class_ivdr_delete_log (
        session_id
    );

