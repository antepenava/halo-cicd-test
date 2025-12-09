-- liquibase formatted sql
-- changeset HALO:1764328966982 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_e2br3_c_5_1_r_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_e2br3_c_5_1_r_delete_log.sql:null:32d65fdfe4e87a2218bcd4dc6c6dcde7b0d80ca9:create

create or replace editionable synonym halo.gom_e2br3_c_5_1_r_delete_log for halodb.vw_gom_e2br3_c_5_1_r_delete_log;

