-- liquibase formatted sql
-- changeset HALO:1764328966750 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_e2br3_c_2_r_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_e2br3_c_2_r_delete_log.sql:null:63bed4871334e19b8fe56f7b3fa4ba59ae632988:create

create or replace editionable synonym halo.gom_e2br3_c_2_r_delete_log for halodb.vw_gom_e2br3_c_2_r_delete_log;

