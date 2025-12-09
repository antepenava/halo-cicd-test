-- liquibase formatted sql
-- changeset HALO:1764328966489 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_e2br3_c_1_6_1_r_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_e2br3_c_1_6_1_r_delete_log.sql:null:ba4bdf438e709c48af9500f4115fa1fe64268e04:create

create or replace editionable synonym halo.gom_e2br3_c_1_6_1_r_delete_log for halodb.vw_gom_e2br3_c_1_6_1_r_delete_log;

