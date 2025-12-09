-- liquibase formatted sql
-- changeset HALODB:1764329140299 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_rmd_x_risk_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_rmd_x_risk_entity_id.sql:null:615be9df23581ef9360941db8a56849da8c91607:create

create index halodb.idx_gom_rmd_x_risk_entity_id on
    halodb.gom_rmd_x_risk (
        entity_id
    );

