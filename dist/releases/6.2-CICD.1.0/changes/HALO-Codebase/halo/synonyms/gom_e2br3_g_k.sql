-- liquibase formatted sql
-- changeset HALO:1764328968809 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_e2br3_g_k.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_e2br3_g_k.sql:null:21981da21d7c1c4e23d7ad3e31585487e9bc9cf2:create

create or replace editionable synonym halo.gom_e2br3_g_k for halodb.vw_gom_e2br3_g_k;

