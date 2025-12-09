-- liquibase formatted sql
-- changeset HALO:1764328981875 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\idap_files_to_create_per_sg.sql
-- sqlcl_snapshot src/database/halo/synonyms/idap_files_to_create_per_sg.sql:null:1257505264ccfad3f0cafdfb353801b47e8283cf:create

create or replace editionable synonym halo.idap_files_to_create_per_sg for halodb.vw_idap_files_to_create_per_sg;

