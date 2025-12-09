-- liquibase formatted sql
-- changeset HALO:1764328966425 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_e2br3_c_1_6_1_r.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_e2br3_c_1_6_1_r.sql:null:a7bc48aaebc150998b68a6282ad96d66c08b6449:create

create or replace editionable synonym halo.gom_e2br3_c_1_6_1_r for halodb.vw_gom_e2br3_c_1_6_1_r;

