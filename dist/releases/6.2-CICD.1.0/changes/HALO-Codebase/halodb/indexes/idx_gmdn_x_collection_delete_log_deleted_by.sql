-- liquibase formatted sql
-- changeset HALODB:1764329106528 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gmdn_x_collection_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gmdn_x_collection_delete_log_deleted_by.sql:null:1cd2e03c00c41dcc697f05583d5f935068b29d11:create

create index halodb.idx_gmdn_x_collection_delete_log_deleted_by on
    halodb.gmdn_x_collection_delete_log (
        deleted_by
    );

