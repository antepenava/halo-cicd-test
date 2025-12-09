-- liquibase formatted sql
-- changeset HALO:1764328968544 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_e2br3_e_x_references.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_e2br3_e_x_references.sql:null:751f72583d0a4ec326bcd736b66cbe3263b0b628:create

create or replace editionable synonym halo.gom_e2br3_e_x_references for halodb.vw_gom_e2br3_e_x_references;

