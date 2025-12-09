-- liquibase formatted sql
-- changeset HALO:1764328997304 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_sp_ing.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_sp_ing.sql:null:ed04ec5f5e2f7801688cbb0694291e85e0661634:create

create or replace editionable synonym halo.mpd_sp_ing for halodb.vw_mpd_sp_ing;

