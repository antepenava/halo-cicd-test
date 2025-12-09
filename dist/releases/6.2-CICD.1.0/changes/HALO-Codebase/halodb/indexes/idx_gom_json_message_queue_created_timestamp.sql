-- liquibase formatted sql
-- changeset HALODB:1764329130131 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_json_message_queue_created_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_json_message_queue_created_timestamp.sql:null:572e116d10bf3574d3913e595e16bfc392a5617c:create

create index halodb.idx_gom_json_message_queue_created_timestamp on
    halodb.gom_json_message_queue (
        created_timestamp
    );

