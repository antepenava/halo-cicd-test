-- liquibase formatted sql
-- changeset HALO:1764328966688 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_e2br3_c_2_r.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_e2br3_c_2_r.sql:null:b4326392d9a95ef9f0292d2c3c1183fd30507514:create

create or replace editionable synonym halo.gom_e2br3_c_2_r for halodb.vw_gom_e2br3_c_2_r;

