-- liquibase formatted sql
-- changeset HALO:1764328979311 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_users_entity.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_users_entity.sql:null:22134ed7cb1348ca09ad92275b33309fd0e53dcc:create

create or replace editionable synonym halo.gom_users_entity for halodb.vw_gom_users_entity;

