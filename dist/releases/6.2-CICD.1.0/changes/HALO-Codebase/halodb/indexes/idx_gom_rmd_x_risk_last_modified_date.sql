-- liquibase formatted sql
-- changeset HALODB:1764329140368 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_rmd_x_risk_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_rmd_x_risk_last_modified_date.sql:null:a8ddefb83ab2b68d42661fbc1d248ebc1f71ab96:create

create index halodb.idx_gom_rmd_x_risk_last_modified_date on
    halodb.gom_rmd_x_risk (
        last_modified_date
    );

