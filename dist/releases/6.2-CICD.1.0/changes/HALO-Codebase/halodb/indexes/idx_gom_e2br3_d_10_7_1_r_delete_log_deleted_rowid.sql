-- liquibase formatted sql
-- changeset HALODB:1764329119233 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_d_10_7_1_r_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_d_10_7_1_r_delete_log_deleted_rowid.sql:null:f0775b4c71c8569833dee6be8a9bee37b40f4abd:create

create index halodb.idx_gom_e2br3_d_10_7_1_r_delete_log_deleted_rowid on
    halodb.gom_e2br3_d_10_7_1_r_delete_log (
        deleted_rowid
    );

