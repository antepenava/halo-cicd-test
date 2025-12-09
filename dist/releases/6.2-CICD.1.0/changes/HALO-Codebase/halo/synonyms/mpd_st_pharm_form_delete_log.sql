-- liquibase formatted sql
-- changeset HALO:1764328998044 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_st_pharm_form_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_st_pharm_form_delete_log.sql:null:312b1ec9ec56003390aceec5cb2edd9d7d2d2b2d:create

create or replace editionable synonym halo.mpd_st_pharm_form_delete_log for halodb.vw_mpd_st_pharm_form_delete_log;

