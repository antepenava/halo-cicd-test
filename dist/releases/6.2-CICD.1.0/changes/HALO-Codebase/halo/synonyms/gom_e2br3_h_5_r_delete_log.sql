-- liquibase formatted sql
-- changeset HALO:1764328970021 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_e2br3_h_5_r_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_e2br3_h_5_r_delete_log.sql:null:c94bb44663d3f3578c32de3f8c1e7697fa6dfb97:create

create or replace editionable synonym halo.gom_e2br3_h_5_r_delete_log for halodb.vw_gom_e2br3_h_5_r_delete_log;

