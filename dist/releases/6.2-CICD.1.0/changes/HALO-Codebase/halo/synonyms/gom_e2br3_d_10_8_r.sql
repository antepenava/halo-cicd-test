-- liquibase formatted sql
-- changeset HALO:1764328967395 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_e2br3_d_10_8_r.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_e2br3_d_10_8_r.sql:null:19be741ee4fc62209eca7dd7805fd351efd85d9a:create

create or replace editionable synonym halo.gom_e2br3_d_10_8_r for halodb.vw_gom_e2br3_d_10_8_r;

