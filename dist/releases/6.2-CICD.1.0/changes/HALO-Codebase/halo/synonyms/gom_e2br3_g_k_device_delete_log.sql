-- liquibase formatted sql
-- changeset HALO:1764328969675 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_e2br3_g_k_device_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_e2br3_g_k_device_delete_log.sql:null:5e0198eddfa3d5106826f42bebc128a053335b4a:create

create or replace editionable synonym halo.gom_e2br3_g_k_device_delete_log for halodb.vw_gom_e2br3_g_k_device_delete_log;

