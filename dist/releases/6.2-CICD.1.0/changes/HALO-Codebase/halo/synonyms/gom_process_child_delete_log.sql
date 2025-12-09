-- liquibase formatted sql
-- changeset HALO:1764328974173 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_process_child_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_process_child_delete_log.sql:null:9f5ad7c7d8109f87f0bc28d5400c21554993f83d:create

create or replace editionable synonym halo.gom_process_child_delete_log for halodb.vw_gom_process_child_delete_log;

