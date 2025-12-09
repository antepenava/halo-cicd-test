-- liquibase formatted sql
-- changeset HALODB:1764329142101 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_rms_x_risk_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_rms_x_risk_last_modified_date.sql:null:27c0b298b94806d0fbb2e56148dea2217cfccc10:create

create index halodb.idx_gom_rms_x_risk_last_modified_date on
    halodb.gom_rms_x_risk (
        last_modified_date
    );

