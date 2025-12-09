-- liquibase formatted sql
-- changeset HALO:1764328978511 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_user_tok.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_user_tok.sql:null:30c75941430d6b7435c84be55f7649df5badca1b:create

create or replace editionable synonym halo.gom_user_tok for halodb.vw_gom_user_tok;

