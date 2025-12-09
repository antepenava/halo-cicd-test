-- liquibase formatted sql
-- changeset HALO:1764328966812 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_e2br3_c_4_r.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_e2br3_c_4_r.sql:null:bb778b8d8880ba51ba719e13ba3994c9b03c7eec:create

create or replace editionable synonym halo.gom_e2br3_c_4_r for halodb.vw_gom_e2br3_c_4_r;

