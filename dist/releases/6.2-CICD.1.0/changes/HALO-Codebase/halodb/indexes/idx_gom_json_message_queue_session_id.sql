-- liquibase formatted sql
-- changeset HALODB:1764329130401 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_json_message_queue_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_json_message_queue_session_id.sql:null:b57085af73877770629d3c5de7e878ca329fb750:create

create index halodb.idx_gom_json_message_queue_session_id on
    halodb.gom_json_message_queue (
        session_id
    );

