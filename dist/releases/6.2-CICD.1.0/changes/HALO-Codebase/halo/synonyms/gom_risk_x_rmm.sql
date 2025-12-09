-- liquibase formatted sql
-- changeset HALO:1764328975844 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_risk_x_rmm.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_risk_x_rmm.sql:null:bc9e60827809b5ff94298f556212da7d33a4c801:create

create or replace editionable synonym halo.gom_risk_x_rmm for halodb.vw_gom_risk_x_rmm;

