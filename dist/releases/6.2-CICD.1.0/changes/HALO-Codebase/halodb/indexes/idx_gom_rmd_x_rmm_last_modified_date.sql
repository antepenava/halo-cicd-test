-- liquibase formatted sql
-- changeset HALODB:1764329140833 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_rmd_x_rmm_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_rmd_x_rmm_last_modified_date.sql:null:be746dff5bbb95e596cd9143ed8bf10794c8f240:create

create index halodb.idx_gom_rmd_x_rmm_last_modified_date on
    halodb.gom_rmd_x_rmm (
        last_modified_date
    );

