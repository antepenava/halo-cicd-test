-- liquibase formatted sql
-- changeset HALO:1764328995616 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_mp_pp_ing.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_mp_pp_ing.sql:null:14a7a4b82b162597316a527f1f7b9f6d8e3ddd78:create

create or replace editionable synonym halo.mpd_mp_pp_ing for halodb.vw_mpd_mp_pp_ing;

