-- liquibase formatted sql
-- changeset HALO:1764328997015 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_sci_ing_grp_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_sci_ing_grp_delete_log.sql:null:0230b9a275d2441eae9601b6d6767052c7e96976:create

create or replace editionable synonym halo.mpd_sci_ing_grp_delete_log for halodb.vw_mpd_sci_ing_grp_delete_log;

