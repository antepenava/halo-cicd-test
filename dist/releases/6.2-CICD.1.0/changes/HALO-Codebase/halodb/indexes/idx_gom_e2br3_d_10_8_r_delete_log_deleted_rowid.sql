-- liquibase formatted sql
-- changeset HALODB:1764329119622 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_d_10_8_r_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_d_10_8_r_delete_log_deleted_rowid.sql:null:1910b07ba7117718b26e7840f2bf43d1e3ace582:create

create index halodb.idx_gom_e2br3_d_10_8_r_delete_log_deleted_rowid on
    halodb.gom_e2br3_d_10_8_r_delete_log (
        deleted_rowid
    );

