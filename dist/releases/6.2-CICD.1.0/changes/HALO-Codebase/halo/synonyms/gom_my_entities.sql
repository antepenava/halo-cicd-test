-- liquibase formatted sql
-- changeset HALO:1764328973131 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_my_entities.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_my_entities.sql:null:e6bb1a4cf494fffe2387394e0611dd86732b5475:create

create or replace editionable synonym halo.gom_my_entities for halodb.vw_gom_my_entities;

