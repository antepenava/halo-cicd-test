-- liquibase formatted sql
-- changeset HALO:1764328992193 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_psr_id.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_psr_id.sql:null:9720f39a3a08275a8d2b527ff7cf13647c4ff092:create

create or replace editionable synonym halo.mir_psr_id for halodb.vw_mir_psr_id;

