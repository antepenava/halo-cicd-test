-- liquibase formatted sql
-- changeset HALO:1764328969738 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_e2br3_h.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_e2br3_h.sql:null:64e8917418fd424847b3a068c7d041fde78d350f:create

create or replace editionable synonym halo.gom_e2br3_h for halodb.vw_gom_e2br3_h;

