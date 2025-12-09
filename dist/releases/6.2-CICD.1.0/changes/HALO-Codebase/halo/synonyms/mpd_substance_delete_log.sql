-- liquibase formatted sql
-- changeset HALO:1764328998289 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_substance_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_substance_delete_log.sql:null:211d4aef24bf60b03d986a132df394acc461a762:create

create or replace editionable synonym halo.mpd_substance_delete_log for halodb.vw_mpd_substance_delete_log;

