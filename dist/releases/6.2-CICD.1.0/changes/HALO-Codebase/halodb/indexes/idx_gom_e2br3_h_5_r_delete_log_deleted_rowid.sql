-- liquibase formatted sql
-- changeset HALODB:1764329127740 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_h_5_r_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_h_5_r_delete_log_deleted_rowid.sql:null:611807195b194eb5f69a76acfe11101d76fd9b84:create

create index halodb.idx_gom_e2br3_h_5_r_delete_log_deleted_rowid on
    halodb.gom_e2br3_h_5_r_delete_log (
        deleted_rowid
    );

