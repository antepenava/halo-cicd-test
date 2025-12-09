-- liquibase formatted sql
-- changeset HALO:1764328968744 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_e2br3_f_r_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_e2br3_f_r_delete_log.sql:null:2b94ac8d907a7da98784f23b1029149ff2f374cd:create

create or replace editionable synonym halo.gom_e2br3_f_r_delete_log for halodb.vw_gom_e2br3_f_r_delete_log;

