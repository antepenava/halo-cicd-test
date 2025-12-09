-- liquibase formatted sql
-- changeset HALO:1764328966926 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_e2br3_c_5_1_r.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_e2br3_c_5_1_r.sql:null:b24c5a579f6b1df4605cc0577d7b77d809e8a731:create

create or replace editionable synonym halo.gom_e2br3_c_5_1_r for halodb.vw_gom_e2br3_c_5_1_r;

