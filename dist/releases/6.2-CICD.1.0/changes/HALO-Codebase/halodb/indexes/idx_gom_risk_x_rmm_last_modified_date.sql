-- liquibase formatted sql
-- changeset HALODB:1764329139916 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_risk_x_rmm_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_risk_x_rmm_last_modified_date.sql:null:43b1a289342b40ca6d9358307a24113bb095acff:create

create index halodb.idx_gom_risk_x_rmm_last_modified_date on
    halodb.gom_risk_x_rmm (
        last_modified_date
    );

