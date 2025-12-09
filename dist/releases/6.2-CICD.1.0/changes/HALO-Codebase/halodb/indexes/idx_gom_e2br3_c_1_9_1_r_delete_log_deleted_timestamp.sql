-- liquibase formatted sql
-- changeset HALODB:1764329117092 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_c_1_9_1_r_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_c_1_9_1_r_delete_log_deleted_timestamp.sql:null:5714dc58953d955c896cf5ff4c97c874e64c5c2b:create

create index halodb.idx_gom_e2br3_c_1_9_1_r_delete_log_deleted_timestamp on
    halodb.gom_e2br3_c_1_9_1_r_delete_log (
        deleted_timestamp
    );

