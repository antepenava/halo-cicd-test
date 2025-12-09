-- liquibase formatted sql
-- changeset HALODB:1764329207487 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_device_class_mdr_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_device_class_mdr_delete_log_session_id.sql:null:2562e2e6ce5ac50a5208b7c346fb8e3fa533d859:create

create index halodb.idx_mir_device_class_mdr_delete_log_session_id on
    halodb.mir_device_class_mdr_delete_log (
        session_id
    );

