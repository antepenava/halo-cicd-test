-- liquibase formatted sql
-- changeset HALO:1764324647352 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_ack_message_id.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_ack_message_id.sql:null:6c4ba01b3b4cd7b0fc8ae46387bbc91ddaec0d77:create

grant alter on halo.seq_ack_message_id to halodb;

grant select on halo.seq_ack_message_id to halodb;

-- grant select on halo.seq_ack_message_id to insiferoot;

