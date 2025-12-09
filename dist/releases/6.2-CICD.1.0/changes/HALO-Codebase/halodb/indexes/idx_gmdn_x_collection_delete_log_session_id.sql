-- liquibase formatted sql
-- changeset HALODB:1764329106776 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gmdn_x_collection_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gmdn_x_collection_delete_log_session_id.sql:null:9eaaa6dbc1c978549b9c21ae2b605f1f2023aab7:create

create index halodb.idx_gmdn_x_collection_delete_log_session_id on
    halodb.gmdn_x_collection_delete_log (
        session_id
    );

