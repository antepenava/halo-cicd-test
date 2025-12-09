-- liquibase formatted sql
-- changeset HALO:1764328963993 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_custom_reports_worksheet_rpts.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_custom_reports_worksheet_rpts.sql:null:17d056b539e98f2c9894198e6a42b4fc8640dbd3:create

create or replace editionable synonym halo.gom_custom_reports_worksheet_rpts for halodb.vw_gom_custom_reports_worksheet_rpts;

