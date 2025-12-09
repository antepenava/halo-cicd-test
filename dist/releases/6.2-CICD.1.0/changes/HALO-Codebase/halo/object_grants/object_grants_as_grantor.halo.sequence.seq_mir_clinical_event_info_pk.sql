-- liquibase formatted sql
-- changeset HALO:1764324659026 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mir_clinical_event_info_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mir_clinical_event_info_pk.sql:null:dfb752656c88c7e6df1c290d2e528740918dfe9c:create

grant alter on halo.seq_mir_clinical_event_info_pk to halodb;

grant select on halo.seq_mir_clinical_event_info_pk to halodb;

-- grant select on halo.seq_mir_clinical_event_info_pk to insiferoot;

