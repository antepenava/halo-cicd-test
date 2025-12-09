-- liquibase formatted sql
-- changeset HALO:1764324647546 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_adr_safety_report_field_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_adr_safety_report_field_pk.sql:null:582a8cb75d2989c36f2f57c7ce2cf3587cf83a6c:create

grant alter on halo.seq_adr_safety_report_field_pk to halodb;

grant select on halo.seq_adr_safety_report_field_pk to halodb;

-- grant select on halo.seq_adr_safety_report_field_pk to insiferoot;

