-- liquibase formatted sql
-- changeset HALO:1764328968354 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_e2br3_e.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_e2br3_e.sql:null:38d5ef40939ce02f71b352e94918d3de25949aea:create

create or replace editionable synonym halo.gom_e2br3_e for halodb.vw_gom_e2br3_e;

