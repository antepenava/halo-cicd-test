-- liquibase formatted sql
-- changeset HALO:1764328994174 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_message_result.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_message_result.sql:null:f8df6399586cc1c2bdc3d03c34e340903816ae34:create

create or replace editionable synonym halo.mpd_message_result for halodb.vw_mpd_message_result;

