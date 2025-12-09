-- liquibase formatted sql
-- changeset HALO:1764328973838 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_orgentity_x_study.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_orgentity_x_study.sql:null:d4754df97a57465049d9d01e788e0fd24c1903b9:create

create or replace editionable synonym halo.gom_orgentity_x_study for halodb.vw_gom_orgentity_x_study;

