-- liquibase formatted sql
-- changeset HALO:1764329002210 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\translations.sql
-- sqlcl_snapshot src/database/halo/synonyms/translations.sql:null:0a3aa5bd89ee4e301f9e380f86d231896d784f2f:create

create or replace editionable synonym halo.translations for halodb.vw_translations;

