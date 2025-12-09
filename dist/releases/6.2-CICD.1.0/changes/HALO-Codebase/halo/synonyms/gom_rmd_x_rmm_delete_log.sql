-- liquibase formatted sql
-- changeset HALO:1764328976194 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_rmd_x_rmm_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_rmd_x_rmm_delete_log.sql:null:06c24bb6fb24b8371624de659f146166a5586f17:create

create or replace editionable synonym halo.gom_rmd_x_rmm_delete_log for halodb.vw_gom_rmd_x_rmm_delete_log;

