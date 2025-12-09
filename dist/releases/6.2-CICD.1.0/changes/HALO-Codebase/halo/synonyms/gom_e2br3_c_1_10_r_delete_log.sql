-- liquibase formatted sql
-- changeset HALO:1764328966362 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_e2br3_c_1_10_r_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_e2br3_c_1_10_r_delete_log.sql:null:c1ddc4c795d0f77040205143613dbe0a15b4d14c:create

create or replace editionable synonym halo.gom_e2br3_c_1_10_r_delete_log for halodb.vw_gom_e2br3_c_1_10_r_delete_log;

