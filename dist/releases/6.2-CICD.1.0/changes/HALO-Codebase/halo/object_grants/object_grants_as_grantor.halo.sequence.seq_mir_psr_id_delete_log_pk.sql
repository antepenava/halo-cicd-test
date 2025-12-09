-- liquibase formatted sql
-- changeset HALO:1764246151467 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mir_psr_id_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mir_psr_id_delete_log_pk.sql:null:c65854bf006feff5ca286b3cbaf5dad3040b16db:create

grant select on halo.seq_mir_psr_id_delete_log_pk to halodb;

