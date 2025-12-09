-- liquibase formatted sql
-- changeset HALODB:1764329104738 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gmdn_collection_x_collection_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gmdn_collection_x_collection_delete_log_session_id.sql:null:255be5a858273a8d819b43636b2556f18d89c5cb:create

create index halodb.idx_gmdn_collection_x_collection_delete_log_session_id on
    halodb.gmdn_collection_x_collection_delete_log (
        session_id
    );

