-- liquibase formatted sql
-- changeset HALODB:1764329111160 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_collection_x_prd_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_collection_x_prd_delete_log_session_id.sql:null:b5d070302ef49989fb2cf8a364f558e922c7447d:create

create index halodb.idx_gom_collection_x_prd_delete_log_session_id on
    halodb.gom_collection_x_prd_delete_log (
        session_id
    );

