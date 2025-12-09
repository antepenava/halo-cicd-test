-- liquibase formatted sql
-- changeset HALO:1764246152678 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mpd_mp_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mpd_mp_delete_log_pk.sql:null:861bec1fd39f22ef4cad8a88a9786ea6aa92b67d:create

grant select on halo.seq_mpd_mp_delete_log_pk to halodb;

