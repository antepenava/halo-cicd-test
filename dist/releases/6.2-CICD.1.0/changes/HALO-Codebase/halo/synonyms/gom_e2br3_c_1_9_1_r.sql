-- liquibase formatted sql
-- changeset HALO:1764328966562 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_e2br3_c_1_9_1_r.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_e2br3_c_1_9_1_r.sql:null:02fecd13faae54cc10c354126031674d04ee6aa8:create

create or replace editionable synonym halo.gom_e2br3_c_1_9_1_r for halodb.vw_gom_e2br3_c_1_9_1_r;

