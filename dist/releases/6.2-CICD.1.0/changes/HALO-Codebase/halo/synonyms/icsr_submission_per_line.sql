-- liquibase formatted sql
-- changeset HALO:1764328981809 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\icsr_submission_per_line.sql
-- sqlcl_snapshot src/database/halo/synonyms/icsr_submission_per_line.sql:null:1cc868b4d6c1508b3eabf3bd44e2ab0dba71e079:create

create or replace editionable synonym halo.icsr_submission_per_line for halodb.vw_icsr_submission_per_line;

