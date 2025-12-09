-- liquibase formatted sql
-- changeset HALO:1764328975257 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_process_master_x_product_temp_audit.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_process_master_x_product_temp_audit.sql:null:eb01992dc8cca40ac8a40262e8cd9b4da992dd22:create

create or replace editionable synonym halo.gom_process_master_x_product_temp_audit for halodb.vw_gom_process_master_x_product_temp_audit
;

