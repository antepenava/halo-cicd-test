-- liquibase formatted sql
-- changeset HALO:1764328966871 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_e2br3_c_4_r_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_e2br3_c_4_r_delete_log.sql:null:4d5e45c946a4c9d0f329e3dc21d3f2df7aa25379:create

create or replace editionable synonym halo.gom_e2br3_c_4_r_delete_log for halodb.vw_gom_e2br3_c_4_r_delete_log;

