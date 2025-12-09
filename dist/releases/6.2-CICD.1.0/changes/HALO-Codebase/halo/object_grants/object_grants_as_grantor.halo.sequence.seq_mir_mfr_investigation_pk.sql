-- liquibase formatted sql
-- changeset HALO:1764324660732 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mir_mfr_investigation_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mir_mfr_investigation_pk.sql:null:6bf2c6cee41c64d870adc68fbf94ce50b4b94329:create

grant alter on halo.seq_mir_mfr_investigation_pk to halodb;

grant select on halo.seq_mir_mfr_investigation_pk to halodb;

-- grant select on halo.seq_mir_mfr_investigation_pk to insiferoot;

