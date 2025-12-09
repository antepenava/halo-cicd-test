-- liquibase formatted sql
-- changeset HALO:1764328976480 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_rms_x_product_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_rms_x_product_delete_log.sql:null:915b224b90a9e7cb9baa88c5244e5a7815672545:create

create or replace editionable synonym halo.gom_rms_x_product_delete_log for halodb.vw_gom_rms_x_product_delete_log;

