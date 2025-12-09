-- liquibase formatted sql
-- changeset HALO:1764328967269 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_e2br3_d_10_7_1_r.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_e2br3_d_10_7_1_r.sql:null:52ff1b7a82f5418acd60439c2bed1f7fda62345f:create

create or replace editionable synonym halo.gom_e2br3_d_10_7_1_r for halodb.vw_gom_e2br3_d_10_7_1_r;

