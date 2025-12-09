-- liquibase formatted sql
-- changeset HALO:1764324664503 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mpd_pi_link_mp_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mpd_pi_link_mp_pk.sql:null:a40a6daa9d5287850db801065407816cde2c16f4:create

grant alter on halo.seq_mpd_pi_link_mp_pk to halodb;

grant select on halo.seq_mpd_pi_link_mp_pk to halodb;

-- grant select on halo.seq_mpd_pi_link_mp_pk to insiferoot;

