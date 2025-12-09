-- liquibase formatted sql
-- changeset HALO:1764324665314 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mpd_st_admin_route_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mpd_st_admin_route_pk.sql:null:cebc85c3a7f9dc79afb95b637f4c797063991531:create

grant alter on halo.seq_mpd_st_admin_route_pk to halodb;

grant select on halo.seq_mpd_st_admin_route_pk to halodb;

-- grant select on halo.seq_mpd_st_admin_route_pk to insiferoot;

