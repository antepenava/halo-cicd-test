-- liquibase formatted sql
-- changeset HALODB:1764329123175 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_e_x_references_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_e_x_references_delete_log_deleted_rowid.sql:null:3d743cd39ac7b7c09aa6808b0925b9f59127963b:create

create index halodb.idx_gom_e2br3_e_x_references_delete_log_deleted_rowid on
    halodb.gom_e2br3_e_x_references_delete_log (
        deleted_rowid
    );

