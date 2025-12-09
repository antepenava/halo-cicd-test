-- liquibase formatted sql
-- changeset HALODB:1764329134049 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_orgentities_id_r_cv.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_orgentities_id_r_cv.sql:null:313a7f7f63644a3659eb3de88807c55cb5a7a5ff:create

create unique index halodb.idx_gom_orgentities_id_r_cv on
    halodb.gom_orgentities (
        orgentities_id,
        revision,
        current_revision
    );

