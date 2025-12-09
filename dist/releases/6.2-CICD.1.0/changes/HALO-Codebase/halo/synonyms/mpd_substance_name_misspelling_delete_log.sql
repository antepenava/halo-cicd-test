-- liquibase formatted sql
-- changeset HALO:1764328998845 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_substance_name_misspelling_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_substance_name_misspelling_delete_log.sql:null:84d1a7bdf096a6c68335b594db095379096c5d3d:create

create or replace editionable synonym halo.mpd_substance_name_misspelling_delete_log for halodb.vw_mpd_substance_name_misspelling_delete_log
;

