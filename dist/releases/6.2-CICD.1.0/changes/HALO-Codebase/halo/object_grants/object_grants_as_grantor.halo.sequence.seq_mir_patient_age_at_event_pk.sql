-- liquibase formatted sql
-- changeset HALO:1764324661283 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mir_patient_age_at_event_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mir_patient_age_at_event_pk.sql:null:21e59a063c2160ce5a15a326d266f8042045f9f9:create

grant alter on halo.seq_mir_patient_age_at_event_pk to halodb;

grant select on halo.seq_mir_patient_age_at_event_pk to halodb;

-- grant select on halo.seq_mir_patient_age_at_event_pk to insiferoot;

