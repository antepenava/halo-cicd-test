-- liquibase formatted sql
-- changeset HALODB:1764329107841 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_agreement_x_org_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_agreement_x_org_delete_log_deleted_rowid.sql:null:481147640847d88edd07a73d85f7d0af4c72bd6a:create

create index halodb.idx_gom_agreement_x_org_delete_log_deleted_rowid on
    halodb.gom_agreement_x_org_delete_log (
        deleted_rowid
    );

