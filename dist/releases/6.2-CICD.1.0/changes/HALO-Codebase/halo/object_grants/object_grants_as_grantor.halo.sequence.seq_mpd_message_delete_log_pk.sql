-- liquibase formatted sql
-- changeset HALO:1764246152428 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mpd_message_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mpd_message_delete_log_pk.sql:null:e203a7fe61099a9a65ac3e9064fa16deda2bc8c9:create

grant select on halo.seq_mpd_message_delete_log_pk to halodb;

