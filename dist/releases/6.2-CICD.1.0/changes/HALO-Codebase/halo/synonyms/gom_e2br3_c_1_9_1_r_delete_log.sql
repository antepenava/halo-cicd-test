-- liquibase formatted sql
-- changeset HALO:1764328966626 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_e2br3_c_1_9_1_r_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_e2br3_c_1_9_1_r_delete_log.sql:null:6a27adb9aab4621fd0fc0ae4f908b8d3dd01fb2e:create

create or replace editionable synonym halo.gom_e2br3_c_1_9_1_r_delete_log for halodb.vw_gom_e2br3_c_1_9_1_r_delete_log;

