-- liquibase formatted sql
-- changeset HALO:1764328968934 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_e2br3_g_k_10_r_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_e2br3_g_k_10_r_delete_log.sql:null:e40c5f418f5721c0ad09cb88cf03540c95cc737c:create

create or replace editionable synonym halo.gom_e2br3_g_k_10_r_delete_log for halodb.vw_gom_e2br3_g_k_10_r_delete_log;

