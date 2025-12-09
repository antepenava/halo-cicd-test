-- liquibase formatted sql
-- changeset HALO:1764328995391 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_mp_package_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_mp_package_delete_log.sql:null:9d085972ef8bfe76d309fb215051eb380e4ac91f:create

create or replace editionable synonym halo.mpd_mp_package_delete_log for halodb.vw_mpd_mp_package_delete_log;

