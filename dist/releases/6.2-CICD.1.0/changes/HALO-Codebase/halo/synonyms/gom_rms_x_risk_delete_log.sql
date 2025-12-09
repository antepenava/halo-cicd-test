-- liquibase formatted sql
-- changeset HALO:1764328976623 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_rms_x_risk_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_rms_x_risk_delete_log.sql:null:7f310b4b1f09e2b7ffb2e824ca3364bf4a7d52e3:create

create or replace editionable synonym halo.gom_rms_x_risk_delete_log for halodb.vw_gom_rms_x_risk_delete_log;

