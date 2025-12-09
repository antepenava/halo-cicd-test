-- liquibase formatted sql
-- changeset HALO:1764328996032 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_mp_prev_dev_prd.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_mp_prev_dev_prd.sql:null:75634c41b5d1206b895e4ccd5e6401f3a6d116f5:create

create or replace editionable synonym halo.mpd_mp_prev_dev_prd for halodb.vw_mpd_mp_prev_dev_prd;

