-- liquibase formatted sql
-- changeset HALO:1764328968033 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_e2br3_d_9_2_r.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_e2br3_d_9_2_r.sql:null:2418d814e1b5782c2709dc548f745e0479a221d6:create

create or replace editionable synonym halo.gom_e2br3_d_9_2_r for halodb.vw_gom_e2br3_d_9_2_r;

