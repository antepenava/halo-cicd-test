-- liquibase formatted sql
-- changeset HALODB:1764329130260 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_json_message_queue_error_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_json_message_queue_error_timestamp.sql:null:4d53fc31b216c0369eb3245d4b211f42ee639853:create

create index halodb.idx_gom_json_message_queue_error_timestamp on
    halodb.gom_json_message_queue (
        error_timestamp
    );

