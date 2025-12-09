-- liquibase formatted sql
-- changeset HALO:1764328973902 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_orgentity_x_study_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_orgentity_x_study_delete_log.sql:null:5ebb646e68447f952d3f6948abe5fb6d603b4c30:create

create or replace editionable synonym halo.gom_orgentity_x_study_delete_log for halodb.vw_gom_orgentity_x_study_delete_log;

