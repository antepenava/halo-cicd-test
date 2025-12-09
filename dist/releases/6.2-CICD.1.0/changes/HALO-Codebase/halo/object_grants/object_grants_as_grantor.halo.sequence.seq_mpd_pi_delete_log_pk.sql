-- liquibase formatted sql
-- changeset HALO:1764246153543 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mpd_pi_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mpd_pi_delete_log_pk.sql:null:7cf762c09463066f9656fc161c429f39fdda548e:create

grant select on halo.seq_mpd_pi_delete_log_pk to halodb;

