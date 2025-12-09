-- liquibase formatted sql
-- changeset HALODB:1764329121960 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_d_9_4_r_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_d_9_4_r_delete_log_deleted_rowid.sql:null:9ad97d19b5ebf0bfbb40b9290bb848c6847824b2:create

create index halodb.idx_gom_e2br3_d_9_4_r_delete_log_deleted_rowid on
    halodb.gom_e2br3_d_9_4_r_delete_log (
        deleted_rowid
    );

