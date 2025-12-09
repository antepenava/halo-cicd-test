-- liquibase formatted sql
-- changeset HALO:1764328998414 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_substance_group_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_substance_group_delete_log.sql:null:9ba447a0105981f10aac3856901821b3790f1e45:create

create or replace editionable synonym halo.mpd_substance_group_delete_log for halodb.vw_mpd_substance_group_delete_log;

