-- liquibase formatted sql
-- changeset HALODB:1764329127277 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_h_3_r_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_h_3_r_delete_log_deleted_rowid.sql:null:c589d9cd549946d5ddaf2ea8a5ed82399018bbe7:create

create index halodb.idx_gom_e2br3_h_3_r_delete_log_deleted_rowid on
    halodb.gom_e2br3_h_3_r_delete_log (
        deleted_rowid
    );

