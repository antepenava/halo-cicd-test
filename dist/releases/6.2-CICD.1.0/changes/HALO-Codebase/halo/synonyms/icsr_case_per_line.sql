-- liquibase formatted sql
-- changeset HALO:1764328981484 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\icsr_case_per_line.sql
-- sqlcl_snapshot src/database/halo/synonyms/icsr_case_per_line.sql:null:3468d2386d737138a0206a8f28f9ec7133812f89:create

create or replace editionable synonym halo.icsr_case_per_line for halodb.vw_icsr_case_per_line;

