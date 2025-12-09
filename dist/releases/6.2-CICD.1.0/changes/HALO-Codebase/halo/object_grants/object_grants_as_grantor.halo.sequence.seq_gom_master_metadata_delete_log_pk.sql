-- liquibase formatted sql
-- changeset HALO:1764246142326 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_gom_master_metadata_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_gom_master_metadata_delete_log_pk.sql:null:9d3e022d049b1d2368405b6d374d2a036332ad1d:create

grant select on halo.seq_gom_master_metadata_delete_log_pk to halodb;

