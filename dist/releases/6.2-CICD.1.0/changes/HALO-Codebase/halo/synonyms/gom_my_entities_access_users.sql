-- liquibase formatted sql
-- changeset HALO:1764328973198 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_my_entities_access_users.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_my_entities_access_users.sql:null:fb45fc457c9c128b0ff5d785ad6783046ac6c070:create

create or replace editionable synonym halo.gom_my_entities_access_users for halodb.vw_gom_my_entities_access_users;

