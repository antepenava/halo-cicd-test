-- liquibase formatted sql
-- changeset HALO:1764328998989 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_substance_subid_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_substance_subid_delete_log.sql:null:9a9c2651e7e94b75ac9ab9deba4f8390feb911fa:create

create or replace editionable synonym halo.mpd_substance_subid_delete_log for halodb.vw_mpd_substance_subid_delete_log;

