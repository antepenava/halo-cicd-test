-- liquibase formatted sql
-- changeset HALO:1764328967833 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_e2br3_d_8_r_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_e2br3_d_8_r_delete_log.sql:null:bec8e3c0cd63444c0a824d9cb86b554997620fb8:create

create or replace editionable synonym halo.gom_e2br3_d_8_r_delete_log for halodb.vw_gom_e2br3_d_8_r_delete_log;

