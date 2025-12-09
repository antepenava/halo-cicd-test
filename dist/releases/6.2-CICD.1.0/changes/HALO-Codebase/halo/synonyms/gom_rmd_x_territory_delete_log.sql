-- liquibase formatted sql
-- changeset HALO:1764328976330 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_rmd_x_territory_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_rmd_x_territory_delete_log.sql:null:0b64772fadc1ec6f0d230432e1bd50f180426535:create

create or replace editionable synonym halo.gom_rmd_x_territory_delete_log for halodb.vw_gom_rmd_x_territory_delete_log;

