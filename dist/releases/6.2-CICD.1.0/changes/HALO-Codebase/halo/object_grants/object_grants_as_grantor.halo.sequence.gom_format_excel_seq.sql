-- liquibase formatted sql
-- changeset HALO:1764324643527 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_format_excel_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_format_excel_seq.sql:null:3a0528639afe3c1304ea0fc328db679d52544c60:create

grant alter on halo.gom_format_excel_seq to halodb;

grant select on halo.gom_format_excel_seq to halodb;

-- grant select on halo.gom_format_excel_seq to insiferoot;

