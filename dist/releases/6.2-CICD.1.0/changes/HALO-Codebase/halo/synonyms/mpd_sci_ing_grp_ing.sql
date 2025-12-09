-- liquibase formatted sql
-- changeset HALO:1764328997074 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_sci_ing_grp_ing.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_sci_ing_grp_ing.sql:null:240950907faf1414c669d810d9b36817b320c3ee:create

create or replace editionable synonym halo.mpd_sci_ing_grp_ing for halodb.vw_mpd_sci_ing_grp_ing;

