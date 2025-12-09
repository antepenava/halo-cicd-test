-- liquibase formatted sql
-- changeset HALO:1764246153970 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mpd_sp_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mpd_sp_delete_log_pk.sql:null:74a740908e68ca8f1b5241a53900c181a593b338:create

grant select on halo.seq_mpd_sp_delete_log_pk to halodb;

