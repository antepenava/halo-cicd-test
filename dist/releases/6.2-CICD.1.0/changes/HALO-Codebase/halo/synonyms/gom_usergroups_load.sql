-- liquibase formatted sql
-- changeset HALO:1764328978988 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_usergroups_load.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_usergroups_load.sql:null:5a692943073ad9e322a0ce0adf60ac2f09762aa2:create

create or replace editionable synonym halo.gom_usergroups_load for halodb.vw_gom_usergroups_load;

