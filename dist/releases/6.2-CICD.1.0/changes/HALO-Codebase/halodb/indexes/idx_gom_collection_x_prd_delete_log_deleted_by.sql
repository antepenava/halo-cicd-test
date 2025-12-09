-- liquibase formatted sql
-- changeset HALODB:1764329110926 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_collection_x_prd_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_collection_x_prd_delete_log_deleted_by.sql:null:e86057e4cc3bd57fd358049687d97eb92c58da96:create

create index halodb.idx_gom_collection_x_prd_delete_log_deleted_by on
    halodb.gom_collection_x_prd_delete_log (
        deleted_by
    );

