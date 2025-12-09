-- liquibase formatted sql
-- changeset HALO:1764328994018 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_message.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_message.sql:null:66c32d0be02382e5cded2e7828200b65987b19b9:create

create or replace editionable synonym halo.mpd_message for halodb.vw_mpd_message;

