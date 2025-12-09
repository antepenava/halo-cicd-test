-- liquibase formatted sql
-- changeset HALO:1764328979107 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_users.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_users.sql:null:598b286ed56091cd3117a7e5be30f54c4c124d55:create

create or replace editionable synonym halo.gom_users for halodb.vw_gom_users;

