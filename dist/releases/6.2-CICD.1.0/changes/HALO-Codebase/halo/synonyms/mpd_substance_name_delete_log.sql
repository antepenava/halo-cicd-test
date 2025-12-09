-- liquibase formatted sql
-- changeset HALO:1764328998712 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_substance_name_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_substance_name_delete_log.sql:null:1d0bd7567dfd835131004ea176f51dc1497b6a01:create

create or replace editionable synonym halo.mpd_substance_name_delete_log for halodb.vw_mpd_substance_name_delete_log;

