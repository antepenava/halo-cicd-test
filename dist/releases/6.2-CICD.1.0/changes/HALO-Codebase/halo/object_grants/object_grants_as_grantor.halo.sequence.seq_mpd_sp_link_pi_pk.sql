-- liquibase formatted sql
-- changeset HALO:1764324665124 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mpd_sp_link_pi_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mpd_sp_link_pi_pk.sql:null:b99ded9fe4c2255270a3db48bd4f2555ef264e8d:create

grant alter on halo.seq_mpd_sp_link_pi_pk to halodb;

grant select on halo.seq_mpd_sp_link_pi_pk to halodb;

-- grant select on halo.seq_mpd_sp_link_pi_pk to insiferoot;

