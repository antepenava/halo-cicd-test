-- liquibase formatted sql
-- changeset HALO:1764328964065 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_cvw_export_status_queue.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_cvw_export_status_queue.sql:null:b6143a6c0b8d4772fe1de4a5b7663c074d0b19a4:create

create or replace editionable synonym halo.gom_cvw_export_status_queue for halodb.vw_gom_cvw_export_status_queue;

