-- liquibase formatted sql
-- changeset HALO:1764328997138 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_sci_ing_grp_ing_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_sci_ing_grp_ing_delete_log.sql:null:fc0b4639a82326ec5f4048ec0920305c60a27bf8:create

create or replace editionable synonym halo.mpd_sci_ing_grp_ing_delete_log for halodb.vw_mpd_sci_ing_grp_ing_delete_log;

