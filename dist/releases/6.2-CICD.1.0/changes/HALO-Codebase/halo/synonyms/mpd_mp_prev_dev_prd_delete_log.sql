-- liquibase formatted sql
-- changeset HALO:1764328996102 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_mp_prev_dev_prd_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_mp_prev_dev_prd_delete_log.sql:null:5d8315a68bdc385e23e23c087c66e0bda073953f:create

create or replace editionable synonym halo.mpd_mp_prev_dev_prd_delete_log for halodb.vw_mpd_mp_prev_dev_prd_delete_log;

