-- liquibase formatted sql
-- changeset HALO:1764328967515 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_e2br3_d_10_8_r_substance.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_e2br3_d_10_8_r_substance.sql:null:c767d1e16d4499c83c28667934b02400c301b76c:create

create or replace editionable synonym halo.gom_e2br3_d_10_8_r_substance for halodb.vw_gom_e2br3_d_10_8_r_substance;

