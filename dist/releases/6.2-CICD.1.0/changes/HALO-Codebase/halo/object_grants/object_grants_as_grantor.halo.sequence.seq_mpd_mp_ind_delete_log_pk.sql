-- liquibase formatted sql
-- changeset HALO:1764246152810 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mpd_mp_ind_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mpd_mp_ind_delete_log_pk.sql:null:e9d1b0c324b0d35dc1d9ef1dfd59dfab4467d30e:create

grant select on halo.seq_mpd_mp_ind_delete_log_pk to halodb;

