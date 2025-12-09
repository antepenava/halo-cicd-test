-- liquibase formatted sql
-- changeset HALO:1764328998553 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_substance_group_substance_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_substance_group_substance_delete_log.sql:null:867cc356f05b5bb310cb3c16a560ea3c830f073d:create

create or replace editionable synonym halo.mpd_substance_group_substance_delete_log for halodb.vw_mpd_substance_group_substance_delete_log
;

