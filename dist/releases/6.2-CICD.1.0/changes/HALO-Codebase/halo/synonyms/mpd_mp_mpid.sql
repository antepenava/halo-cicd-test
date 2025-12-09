-- liquibase formatted sql
-- changeset HALO:1764328995019 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_mp_mpid.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_mp_mpid.sql:null:af0d93c73d2f074bb0c3748167f56aae0b3bb275:create

create or replace editionable synonym halo.mpd_mp_mpid for halodb.vw_mpd_mp_mpid;

