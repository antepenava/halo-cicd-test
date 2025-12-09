-- liquibase formatted sql
-- changeset HALO:1764328988119 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_clinical_event_info.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_clinical_event_info.sql:null:ed9b113d1e5e1742ffcae426c6189bd51c9614f0:create

create or replace editionable synonym halo.mir_clinical_event_info for halodb.vw_mir_clinical_event_info;

