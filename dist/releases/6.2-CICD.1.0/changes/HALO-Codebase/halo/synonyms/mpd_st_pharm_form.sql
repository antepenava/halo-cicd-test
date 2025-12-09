-- liquibase formatted sql
-- changeset HALO:1764328997980 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_st_pharm_form.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_st_pharm_form.sql:null:6e06f4691e7385017a38d747921f8b505e4b9793:create

create or replace editionable synonym halo.mpd_st_pharm_form for halodb.vw_mpd_st_pharm_form;

