-- liquibase formatted sql
-- changeset HALODB:1764329129529 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_event_listedness_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_event_listedness_delete_log_deleted_timestamp.sql:null:0f14ebb2c4d4bb7cb3cec22a1a72a503cc33bea7:create

create index halodb.idx_gom_event_listedness_delete_log_deleted_timestamp on
    halodb.gom_event_listedness_delete_log (
        deleted_timestamp
    );

