-- liquibase formatted sql
-- changeset HALO:1764328967647 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_e2br3_d_7_1_r.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_e2br3_d_7_1_r.sql:null:5dbec0c14c9f155d042fa7a191cf34d6d4a22db0:create

create or replace editionable synonym halo.gom_e2br3_d_7_1_r for halodb.vw_gom_e2br3_d_7_1_r;

