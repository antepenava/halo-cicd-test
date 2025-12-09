-- liquibase formatted sql
-- changeset HALO:1764328965526 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_doc_temp.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_doc_temp.sql:null:82adf16f50946e3926694ef1ed86b918f90cf496:create

create or replace editionable synonym halo.gom_doc_temp for halodb.vw_gom_doc_temp;

