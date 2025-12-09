-- liquibase formatted sql
-- changeset HALO:1764324647689 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_adr_safety_report_rfi_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_adr_safety_report_rfi_pk.sql:null:6433e164ab3085b0c74e7a036b109db36c9cc170:create

grant alter on halo.seq_adr_safety_report_rfi_pk to halodb;

grant select on halo.seq_adr_safety_report_rfi_pk to halodb;

-- grant select on halo.seq_adr_safety_report_rfi_pk to insiferoot;

