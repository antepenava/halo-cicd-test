-- liquibase formatted sql
-- changeset HALO:1764328981081 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\halo_bot_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/halo_bot_log.sql:null:b5f782a17448c8ab4a0abad27b1d9e1bc9e4a6f7:create

create or replace editionable synonym halo.halo_bot_log for halodb.vw_halo_bot_log;

