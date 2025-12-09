-- liquibase formatted sql
-- changeset HALO:1764328974379 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_process_crossref.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_process_crossref.sql:null:571cd69b4cb139ea1eb0fa5d516ece891f7df2f1:create

create or replace editionable synonym halo.gom_process_crossref for halodb.vw_gom_process_crossref;

