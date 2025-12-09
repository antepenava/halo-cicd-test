-- liquibase formatted sql
-- changeset HALO:1764328996952 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_sci_ing_grp.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_sci_ing_grp.sql:null:d307d06d1595f61fbb380b4581778ae0508e53ce:create

create or replace editionable synonym halo.mpd_sci_ing_grp for halodb.vw_mpd_sci_ing_grp;

