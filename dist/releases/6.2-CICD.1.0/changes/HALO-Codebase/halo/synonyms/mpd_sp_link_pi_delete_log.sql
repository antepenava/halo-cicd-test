-- liquibase formatted sql
-- changeset HALO:1764328997572 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_sp_link_pi_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_sp_link_pi_delete_log.sql:null:5326f78581a09cc18bde58c5a2b8c70e14417006:create

create or replace editionable synonym halo.mpd_sp_link_pi_delete_log for halodb.vw_mpd_sp_link_pi_delete_log;

