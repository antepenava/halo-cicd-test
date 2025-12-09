-- liquibase formatted sql
-- changeset HALO:1764328997191 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_sp.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_sp.sql:null:b4eb1d31ea991a46a3e6d116bdabba7c3953630c:create

create or replace editionable synonym halo.mpd_sp for halodb.vw_mpd_sp;

