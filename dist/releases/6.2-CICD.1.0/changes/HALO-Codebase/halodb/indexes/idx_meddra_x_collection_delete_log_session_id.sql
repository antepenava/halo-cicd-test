-- liquibase formatted sql
-- changeset HALODB:1764329201358 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_x_collection_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_x_collection_delete_log_session_id.sql:null:8258dc10a2f3849a471da956847cc184046299cd:create

create index halodb.idx_meddra_x_collection_delete_log_session_id on
    halodb.meddra_x_collection_delete_log (
        session_id
    );

