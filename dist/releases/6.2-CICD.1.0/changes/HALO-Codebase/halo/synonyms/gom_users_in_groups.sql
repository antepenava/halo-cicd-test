-- liquibase formatted sql
-- changeset HALO:1764328979427 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_users_in_groups.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_users_in_groups.sql:null:cb4e29748b52ec0eb069b7fccfa23f2871a8b387:create

create or replace editionable synonym halo.gom_users_in_groups for halodb.vw_gom_users_in_groups;

