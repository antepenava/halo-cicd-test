-- liquibase formatted sql
-- changeset HALODB:1764329111572 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_collection_x_prd_flat_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_collection_x_prd_flat_delete_log_session_id.sql:null:96be6942cc6dd8b7bdb127f20226b6cbf35bf03a:create

create index halodb.idx_gom_collection_x_prd_flat_delete_log_session_id on
    halodb.gom_collection_x_prd_flat_delete_log (
        session_id
    );

