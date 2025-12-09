-- liquibase formatted sql
-- changeset HALODB:1764329133980 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_orgentities_id_cv.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_orgentities_id_cv.sql:null:8cf6eb1e66c03f633b78f3cc657f10bed138db51:create

create index halodb.idx_gom_orgentities_id_cv on
    halodb.gom_orgentities (
        orgentities_id,
        current_revision
    );

