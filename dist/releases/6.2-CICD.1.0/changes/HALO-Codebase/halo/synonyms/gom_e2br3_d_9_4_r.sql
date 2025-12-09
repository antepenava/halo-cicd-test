-- liquibase formatted sql
-- changeset HALO:1764328968161 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_e2br3_d_9_4_r.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_e2br3_d_9_4_r.sql:null:a45702306c74d470c208ddd979340b0c3fd57b78:create

create or replace editionable synonym halo.gom_e2br3_d_9_4_r for halodb.vw_gom_e2br3_d_9_4_r;

