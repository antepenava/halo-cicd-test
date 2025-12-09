-- liquibase formatted sql
-- changeset HALO:1764328975482 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_process_master_x_territory_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_process_master_x_territory_delete_log.sql:null:d8f2c7de87f7e144be54e64e84287165b075f952:create

create or replace editionable synonym halo.gom_process_master_x_territory_delete_log for halodb.vw_gom_process_master_x_territory_delete_log
;

