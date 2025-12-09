-- liquibase formatted sql
-- changeset HALO:1764328978769 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_usergroups.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_usergroups.sql:null:c50af6feaf0be09b613ff509d5c401449cb823f3:create

create or replace editionable synonym halo.gom_usergroups for halodb.vw_gom_usergroups;

