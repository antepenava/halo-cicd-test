-- liquibase formatted sql
-- changeset HALO:1764328969540 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_e2br3_g_k_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_e2br3_g_k_delete_log.sql:null:d3a6fd89775a20c61dd2478898980920b6a28aea:create

create or replace editionable synonym halo.gom_e2br3_g_k_delete_log for halodb.vw_gom_e2br3_g_k_delete_log;

