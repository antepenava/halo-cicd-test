-- liquibase formatted sql
-- changeset HALO:1764328978183 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_user_entities.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_user_entities.sql:null:702cc10d8b6e03f045c945aaf2cc15483e460136:create

create or replace editionable synonym halo.gom_user_entities for halodb.vw_gom_user_entities;

