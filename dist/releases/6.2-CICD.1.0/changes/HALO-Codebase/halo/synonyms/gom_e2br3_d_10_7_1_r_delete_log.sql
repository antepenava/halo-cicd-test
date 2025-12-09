-- liquibase formatted sql
-- changeset HALO:1764328967328 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_e2br3_d_10_7_1_r_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_e2br3_d_10_7_1_r_delete_log.sql:null:f1a575bbfc10696f5835d87fd80e10265e40724b:create

create or replace editionable synonym halo.gom_e2br3_d_10_7_1_r_delete_log for halodb.vw_gom_e2br3_d_10_7_1_r_delete_log;

