-- liquibase formatted sql
-- changeset HALO:1764328970778 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_fu_intake_staging.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_fu_intake_staging.sql:null:3943a1b431fbd8f17d283948b5a9ae7f6d1aa93a:create

create or replace editionable synonym halo.gom_fu_intake_staging for halodb.vw_gom_fu_intake_staging;

