-- liquibase formatted sql
-- changeset HALO:1764328981745 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\icsr_revision_per_line_poc.sql
-- sqlcl_snapshot src/database/halo/synonyms/icsr_revision_per_line_poc.sql:null:1b168407354227286d3bd0fd50e9f09f5abbba8d:create

create or replace editionable synonym halo.icsr_revision_per_line_poc for halodb.icsr_revision_per_line_poc;

