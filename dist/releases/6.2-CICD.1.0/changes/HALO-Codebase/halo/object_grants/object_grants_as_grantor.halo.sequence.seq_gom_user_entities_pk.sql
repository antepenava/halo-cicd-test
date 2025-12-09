-- liquibase formatted sql
-- changeset HALO:1764246144067 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_gom_user_entities_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_gom_user_entities_pk.sql:null:443272d9ed5092e661e7e286961ac10f28d16be6:create

grant select on halo.seq_gom_user_entities_pk to halodb;

