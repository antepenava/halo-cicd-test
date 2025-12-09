-- liquibase formatted sql
-- changeset HALO:1764324642170 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_documents_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_documents_seq.sql:null:0cbc2da9f7ffe36924045a0aa518443ceb8c2545:create

grant alter on halo.gom_documents_seq to halodb;

grant select on halo.gom_documents_seq to halodb;

-- grant select on halo.gom_documents_seq to insiferoot;

