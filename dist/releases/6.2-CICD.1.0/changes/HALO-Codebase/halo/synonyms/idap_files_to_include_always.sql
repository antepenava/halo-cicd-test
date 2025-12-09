-- liquibase formatted sql
-- changeset HALO:1764328981941 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\idap_files_to_include_always.sql
-- sqlcl_snapshot src/database/halo/synonyms/idap_files_to_include_always.sql:null:b031d4351a106110bebe7e38f0d8489e16bf3c08:create

create or replace editionable synonym halo.idap_files_to_include_always for halodb.vw_idap_files_to_include_always;

