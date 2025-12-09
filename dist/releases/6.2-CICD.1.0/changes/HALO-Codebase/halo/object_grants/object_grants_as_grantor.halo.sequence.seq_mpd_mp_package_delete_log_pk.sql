-- liquibase formatted sql
-- changeset HALO:1764246153098 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mpd_mp_package_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mpd_mp_package_delete_log_pk.sql:null:6e5b49021ba694f4cea547108f39da90ff564377:create

grant select on halo.seq_mpd_mp_package_delete_log_pk to halodb;

