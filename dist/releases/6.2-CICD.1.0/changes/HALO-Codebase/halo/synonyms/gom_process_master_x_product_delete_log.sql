-- liquibase formatted sql
-- changeset HALO:1764328975185 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_process_master_x_product_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_process_master_x_product_delete_log.sql:null:27720e68a0298ba69d45dbc5a3205864a1bf16ef:create

create or replace editionable synonym halo.gom_process_master_x_product_delete_log for halodb.vw_gom_process_master_x_product_delete_log
;

