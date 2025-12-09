-- liquibase formatted sql
-- changeset HALO:1764246151256 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mir_patient_info_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mir_patient_info_delete_log_pk.sql:null:bd2d402c0a661fd1b3ba02ab35fb0d6e030ba217:create

grant select on halo.seq_mir_patient_info_delete_log_pk to halodb;

