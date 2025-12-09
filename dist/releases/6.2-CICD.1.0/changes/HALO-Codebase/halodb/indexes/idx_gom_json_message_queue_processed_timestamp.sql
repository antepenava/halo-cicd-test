-- liquibase formatted sql
-- changeset HALODB:1764329130334 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_json_message_queue_processed_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_json_message_queue_processed_timestamp.sql:null:030d54329d69fcc3f677b190778ec6098cb8950f:create

create index halodb.idx_gom_json_message_queue_processed_timestamp on
    halodb.gom_json_message_queue (
        processed_timestamp
    );

