-- liquibase formatted sql
-- changeset HALO:1764324665220 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mpd_sp_tmp_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mpd_sp_tmp_pk.sql:null:9c4037f9039db99bdf9a0499cc47a363701110c1:create

grant alter on halo.seq_mpd_sp_tmp_pk to halodb;

grant select on halo.seq_mpd_sp_tmp_pk to halodb;

-- grant select on halo.seq_mpd_sp_tmp_pk to insiferoot;

