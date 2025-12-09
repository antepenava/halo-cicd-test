-- liquibase formatted sql
-- changeset HALO:1764328967970 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_e2br3_d_8_r_substance_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_e2br3_d_8_r_substance_delete_log.sql:null:e143b51f44e72558607a8f9d491abfbc2ded8fea:create

create or replace editionable synonym halo.gom_e2br3_d_8_r_substance_delete_log for halodb.vw_gom_e2br3_d_8_r_substance_delete_log;

