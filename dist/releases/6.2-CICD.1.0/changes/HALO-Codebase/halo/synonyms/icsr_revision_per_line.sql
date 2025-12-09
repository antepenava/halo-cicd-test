-- liquibase formatted sql
-- changeset HALO:1764328981680 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\icsr_revision_per_line.sql
-- sqlcl_snapshot src/database/halo/synonyms/icsr_revision_per_line.sql:null:0cafea89751bea24b258452c304c9c4303451037:create

create or replace editionable synonym halo.icsr_revision_per_line for halodb.vw_icsr_revision_per_line;

