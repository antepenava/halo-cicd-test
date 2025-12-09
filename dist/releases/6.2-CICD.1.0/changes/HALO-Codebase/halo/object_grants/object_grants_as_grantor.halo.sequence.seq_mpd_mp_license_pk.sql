-- liquibase formatted sql
-- changeset HALO:1764324663334 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mpd_mp_license_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mpd_mp_license_pk.sql:null:243a565255f55cef99f65f0cbc5d39c550471171:create

grant alter on halo.seq_mpd_mp_license_pk to halodb;

grant select on halo.seq_mpd_mp_license_pk to halodb;

-- grant select on halo.seq_mpd_mp_license_pk to insiferoot;

