-- liquibase formatted sql
-- changeset HALO:1764324643730 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_iscr_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_iscr_seq.sql:null:c04c635663b06a1464a6e0c7b91cd637c0eb316f:create

grant alter on halo.gom_iscr_seq to halodb;

grant select on halo.gom_iscr_seq to halodb;

-- grant select on halo.gom_iscr_seq to insiferoot;

