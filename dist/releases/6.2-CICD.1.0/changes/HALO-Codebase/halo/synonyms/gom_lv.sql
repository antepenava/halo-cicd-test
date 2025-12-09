-- liquibase formatted sql
-- changeset HALO:1764328971908 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_lv.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_lv.sql:null:c50e41c614b01b563af81ecbcc9da60495bf76ff:create

create or replace editionable synonym halo.gom_lv for halodb.vw_gom_lv;

