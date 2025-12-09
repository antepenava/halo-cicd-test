-- liquibase formatted sql
-- changeset HALO:1764328963505 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_custom_report_analysis.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_custom_report_analysis.sql:null:50d52da97e91965f23738c8fcb165fda176c41a8:create

create or replace editionable synonym halo.gom_custom_report_analysis for halodb.vw_gom_custom_report_analysis;

