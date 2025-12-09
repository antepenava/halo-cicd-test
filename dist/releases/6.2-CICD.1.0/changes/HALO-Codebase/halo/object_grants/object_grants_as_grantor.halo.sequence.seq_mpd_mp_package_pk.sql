-- liquibase formatted sql
-- changeset HALO:1764324663623 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mpd_mp_package_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mpd_mp_package_pk.sql:null:2089d7f08ae143d79d8a410577c227fdb6abc1cc:create

grant alter on halo.seq_mpd_mp_package_pk to halodb;

grant select on halo.seq_mpd_mp_package_pk to halodb;

-- grant select on halo.seq_mpd_mp_package_pk to insiferoot;

