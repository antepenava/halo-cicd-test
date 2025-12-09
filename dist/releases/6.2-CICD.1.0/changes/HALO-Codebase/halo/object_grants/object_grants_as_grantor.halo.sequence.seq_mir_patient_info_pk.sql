-- liquibase formatted sql
-- changeset HALO:1764324661461 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mir_patient_info_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mir_patient_info_pk.sql:null:8709009ec5cf794e77d968607f7a28899ddb1ba6:create

grant alter on halo.seq_mir_patient_info_pk to halodb;

grant select on halo.seq_mir_patient_info_pk to halodb;

-- grant select on halo.seq_mir_patient_info_pk to insiferoot;

