-- liquibase formatted sql
-- changeset HALO:1764246136899 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.mq_queue_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.mq_queue_seq.sql:null:20491c5084075888264ff14b5da2564f08814f31:create

grant select on halo.mq_queue_seq to halodb;

