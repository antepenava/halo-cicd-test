-- liquibase formatted sql
-- changeset HALO:1764328972391 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_lv_temp.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_lv_temp.sql:null:c02f6426faba82829e92332d6b04d56c89516a8a:create

create or replace editionable synonym halo.gom_lv_temp for halodb.vw_gom_lv_temp;

