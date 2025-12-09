-- liquibase formatted sql
-- changeset HALO:1764328988330 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_clinical_event_info_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_clinical_event_info_delete_log.sql:null:741e9aae7391fce388aec69ace6fb2edda15f637:create

create or replace editionable synonym halo.mir_clinical_event_info_delete_log for halodb.vw_mir_clinical_event_info_delete_log;

