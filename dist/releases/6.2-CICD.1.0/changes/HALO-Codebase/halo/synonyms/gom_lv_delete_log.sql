-- liquibase formatted sql
-- changeset HALO:1764328971973 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_lv_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_lv_delete_log.sql:null:b3168f01f0cb93a5f2e5bbdb175911fddabb5189:create

create or replace editionable synonym halo.gom_lv_delete_log for halodb.vw_gom_lv_delete_log;

