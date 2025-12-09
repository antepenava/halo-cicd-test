-- liquibase formatted sql
-- changeset HALO:1764328992053 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_psr.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_psr.sql:null:080b6faf0788e6f33d322e3ec64ca02601819747:create

create or replace editionable synonym halo.mir_psr for halodb.vw_mir_psr;

