-- liquibase formatted sql
-- changeset HALO:1764328976055 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_rmd_x_risk_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_rmd_x_risk_delete_log.sql:null:a0655aff3348baf003160ed8344e9f2cbe1c97be:create

create or replace editionable synonym halo.gom_rmd_x_risk_delete_log for halodb.vw_gom_rmd_x_risk_delete_log;

