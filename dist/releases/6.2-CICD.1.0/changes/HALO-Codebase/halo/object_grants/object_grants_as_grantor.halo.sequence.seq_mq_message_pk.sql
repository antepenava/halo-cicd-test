-- liquibase formatted sql
-- changeset HALO:1764246155047 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mq_message_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mq_message_pk.sql:null:e02deccde099c8c96dda92df8cb00e26b1ff23f4:create

grant select on halo.seq_mq_message_pk to halodb;

