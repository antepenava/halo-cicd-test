-- liquibase formatted sql
-- changeset HALO:1764328975919 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_risk_x_rmm_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_risk_x_rmm_delete_log.sql:null:80d3ab6b835ae57b6a4d4ed4c8670b1595957cac:create

create or replace editionable synonym halo.gom_risk_x_rmm_delete_log for halodb.vw_gom_risk_x_rmm_delete_log;

