-- liquibase formatted sql
-- changeset HALO:1764328977987 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_tenants.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_tenants.sql:null:e9dee17e91b6a9619c6d5287600a96971306b459:create

create or replace editionable synonym halo.gom_tenants for halodb.vw_gom_tenants;

