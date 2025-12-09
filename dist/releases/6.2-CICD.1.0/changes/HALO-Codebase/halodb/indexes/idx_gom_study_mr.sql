-- liquibase formatted sql
-- changeset HALODB:1764329143633 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_study_mr.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_study_mr.sql:null:31c8d47df09770615a04ccd9119649fd293fc86c:create

create unique index halodb.idx_gom_study_mr on
    halodb.gom_study (
        master_id,
        revision
    );

