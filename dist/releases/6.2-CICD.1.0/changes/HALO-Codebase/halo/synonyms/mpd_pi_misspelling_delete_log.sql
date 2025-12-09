-- liquibase formatted sql
-- changeset HALO:1764328996820 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_pi_misspelling_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_pi_misspelling_delete_log.sql:null:e712734fbb45d8f59478366e1e87f418adf08c58:create

create or replace editionable synonym halo.mpd_pi_misspelling_delete_log for halodb.vw_mpd_pi_misspelling_delete_log;

