-- liquibase formatted sql
-- changeset HALO:1764328996625 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_pi_link_mp.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_pi_link_mp.sql:null:455d3ac6005e64842f7f3704e96ac60bbb42a161:create

create or replace editionable synonym halo.mpd_pi_link_mp for halodb.vw_mpd_pi_link_mp;

