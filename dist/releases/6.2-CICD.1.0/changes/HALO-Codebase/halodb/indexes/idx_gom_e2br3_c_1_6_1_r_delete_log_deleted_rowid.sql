-- liquibase formatted sql
-- changeset HALODB:1764329116637 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_c_1_6_1_r_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_c_1_6_1_r_delete_log_deleted_rowid.sql:null:642c1e93ddf773211b86a235e926ef28a35c1d99:create

create index halodb.idx_gom_e2br3_c_1_6_1_r_delete_log_deleted_rowid on
    halodb.gom_e2br3_c_1_6_1_r_delete_log (
        deleted_rowid
    );

