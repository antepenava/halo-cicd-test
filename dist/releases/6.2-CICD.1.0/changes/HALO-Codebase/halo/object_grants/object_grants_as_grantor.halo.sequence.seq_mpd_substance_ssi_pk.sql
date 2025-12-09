-- liquibase formatted sql
-- changeset HALO:1764324666306 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mpd_substance_ssi_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mpd_substance_ssi_pk.sql:null:0303f00787abafa4c1aaa20b9e8efbc9a554d275:create

grant alter on halo.seq_mpd_substance_ssi_pk to halodb;

grant select on halo.seq_mpd_substance_ssi_pk to halodb;

-- grant select on halo.seq_mpd_substance_ssi_pk to insiferoot;

