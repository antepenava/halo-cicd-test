-- liquibase formatted sql
-- changeset HALO:1764328996691 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_pi_link_mp_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_pi_link_mp_delete_log.sql:null:e816c49792c7f71991d9f82ee8438a1b34fd1675:create

create or replace editionable synonym halo.mpd_pi_link_mp_delete_log for halodb.vw_mpd_pi_link_mp_delete_log;

