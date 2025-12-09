-- liquibase formatted sql
-- changeset HALO:1764328969879 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_e2br3_h_3_r_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_e2br3_h_3_r_delete_log.sql:null:67065a2d6c282b94bd5bb8103ba1feb5edb0b2b6:create

create or replace editionable synonym halo.gom_e2br3_h_3_r_delete_log for halodb.vw_gom_e2br3_h_3_r_delete_log;

