-- liquibase formatted sql
-- changeset HALO:1764328988000 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_admin_info.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_admin_info.sql:null:94e0ff71d91e911d2ec59dd027bc564adba3b3f6:create

create or replace editionable synonym halo.mir_admin_info for halodb.vw_mir_admin_info;

