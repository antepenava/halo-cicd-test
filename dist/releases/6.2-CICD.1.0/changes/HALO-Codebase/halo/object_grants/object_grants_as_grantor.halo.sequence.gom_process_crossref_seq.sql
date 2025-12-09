-- liquibase formatted sql
-- changeset HALO:1764324644536 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_process_crossref_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_process_crossref_seq.sql:null:ef00067006c646110f67b6a2440af86d6a8da31c:create

grant alter on halo.gom_process_crossref_seq to halodb;

grant select on halo.gom_process_crossref_seq to halodb;

-- grant select on halo.gom_process_crossref_seq to insiferoot;

