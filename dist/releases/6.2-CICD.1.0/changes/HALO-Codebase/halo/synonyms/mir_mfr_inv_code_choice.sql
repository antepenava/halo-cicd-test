-- liquibase formatted sql
-- changeset HALO:1764328990713 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_mfr_inv_code_choice.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_mfr_inv_code_choice.sql:null:cb8ca094cefc3feadf7b21e066474a9ed129d2a5:create

create or replace editionable synonym halo.mir_mfr_inv_code_choice for halodb.vw_mir_mfr_inv_code_choice;

