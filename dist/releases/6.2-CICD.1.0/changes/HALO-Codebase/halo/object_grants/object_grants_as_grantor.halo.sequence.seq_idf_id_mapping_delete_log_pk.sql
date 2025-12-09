-- liquibase formatted sql
-- changeset HALO:1764246145431 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_idf_id_mapping_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_idf_id_mapping_delete_log_pk.sql:null:e55f077ff83bbf3a4f1ede71a7241685dccaefc3:create

grant select on halo.seq_idf_id_mapping_delete_log_pk to halodb;

