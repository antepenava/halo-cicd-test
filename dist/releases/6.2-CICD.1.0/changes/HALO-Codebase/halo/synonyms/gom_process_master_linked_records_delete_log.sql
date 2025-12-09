-- liquibase formatted sql
-- changeset HALO:1764328974713 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_process_master_linked_records_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_process_master_linked_records_delete_log.sql:null:18592fad7159370a23921a3bf96b739c0eddf868:create

create or replace editionable synonym halo.gom_process_master_linked_records_delete_log for halodb.vw_gom_process_master_linked_records_delete_log
;

