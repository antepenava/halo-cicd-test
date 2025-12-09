-- liquibase formatted sql
-- changeset HALO:1764328976771 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_schedule.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_schedule.sql:null:2e59d6ce9ecd162847b375b4f1dcae7f486b3f14:create

create or replace editionable synonym halo.gom_schedule for halodb.vw_gom_schedule;

