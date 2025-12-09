-- liquibase formatted sql
-- changeset HALO:1764246141882 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_gom_json_message_queue_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_gom_json_message_queue_pk.sql:null:589b7d0d7523cc1d721c3f1e7a27c47cae3fe390:create

grant select on halo.seq_gom_json_message_queue_pk to halodb;

