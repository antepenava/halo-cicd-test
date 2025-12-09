-- liquibase formatted sql
-- changeset HALO:1764324663419 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mpd_mp_mpid_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mpd_mp_mpid_pk.sql:null:4cf220d5e29e6ec0ffeea06266c63ecffb26142a:create

grant alter on halo.seq_mpd_mp_mpid_pk to halodb;

grant select on halo.seq_mpd_mp_mpid_pk to halodb;

-- grant select on halo.seq_mpd_mp_mpid_pk to insiferoot;

