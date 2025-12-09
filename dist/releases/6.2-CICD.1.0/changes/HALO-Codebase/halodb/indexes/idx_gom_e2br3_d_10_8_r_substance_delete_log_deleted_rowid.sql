-- liquibase formatted sql
-- changeset HALODB:1764329120018 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_d_10_8_r_substance_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_d_10_8_r_substance_delete_log_deleted_rowid.sql:null:3098ff8d98474cce61223c21f4e8776d96425103:create

create index halodb.idx_gom_e2br3_d_10_8_r_substance_delete_log_deleted_rowid on
    halodb.gom_e2br3_d_10_8_r_substance_delete_log (
        deleted_rowid
    );

