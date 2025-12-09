-- liquibase formatted sql
-- changeset HALO:1764328972048 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_lv_load.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_lv_load.sql:null:790b0a774e4731b177612af83982d0ba23268771:create

create or replace editionable synonym halo.gom_lv_load for halodb.vw_gom_lv_load;

