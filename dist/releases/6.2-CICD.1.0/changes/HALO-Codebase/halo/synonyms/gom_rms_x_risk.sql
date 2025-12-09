-- liquibase formatted sql
-- changeset HALO:1764328976555 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_rms_x_risk.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_rms_x_risk.sql:null:a6d8f940292c58c30ed07e0fabb96c687bfd0029:create

create or replace editionable synonym halo.gom_rms_x_risk for halodb.vw_gom_rms_x_risk;

