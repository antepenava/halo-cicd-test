-- liquibase formatted sql
-- changeset HALO:1764328999559 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\npcg_load.sql
-- sqlcl_snapshot src/database/halo/synonyms/npcg_load.sql:null:c77d71adc11a84f92bbb68c8ca70b505f2986ecd:create

create or replace editionable synonym halo.npcg_load for halodb.vw_npcg_load;

