-- liquibase formatted sql
-- changeset HALODB:1764329116182 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_c_1_10_r_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_c_1_10_r_delete_log_deleted_rowid.sql:null:aebea0817c3eb4aca0c23aeddd5f039aabc790ab:create

create index halodb.idx_gom_e2br3_c_1_10_r_delete_log_deleted_rowid on
    halodb.gom_e2br3_c_1_10_r_delete_log (
        deleted_rowid
    );

