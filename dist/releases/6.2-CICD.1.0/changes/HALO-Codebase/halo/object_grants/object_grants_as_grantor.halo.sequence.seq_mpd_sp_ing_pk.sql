-- liquibase formatted sql
-- changeset HALO:1764324664948 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mpd_sp_ing_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mpd_sp_ing_pk.sql:null:8d3763302d8eeb8a91c9cff5cf2afcea5c459d2e:create

grant alter on halo.seq_mpd_sp_ing_pk to halodb;

grant select on halo.seq_mpd_sp_ing_pk to halodb;

-- grant select on halo.seq_mpd_sp_ing_pk to insiferoot;

