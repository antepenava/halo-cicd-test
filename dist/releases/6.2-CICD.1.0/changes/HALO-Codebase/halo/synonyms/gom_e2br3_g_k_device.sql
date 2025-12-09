-- liquibase formatted sql
-- changeset HALO:1764328969604 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_e2br3_g_k_device.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_e2br3_g_k_device.sql:null:7a2c3a2c889f0fa1a53358835444123357029ebe:create

create or replace editionable synonym halo.gom_e2br3_g_k_device for halodb.vw_gom_e2br3_g_k_device;

