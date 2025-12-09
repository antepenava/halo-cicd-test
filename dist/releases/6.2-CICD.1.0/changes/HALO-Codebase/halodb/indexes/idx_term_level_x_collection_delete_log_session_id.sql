-- liquibase formatted sql
-- changeset HALODB:1764329251948 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_term_level_x_collection_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_term_level_x_collection_delete_log_session_id.sql:null:b24b4c4fe02888f3d1155675b8a68e42884adfda:create

create index halodb.idx_term_level_x_collection_delete_log_session_id on
    halodb.term_level_x_collection_delete_log (
        session_id
    );

