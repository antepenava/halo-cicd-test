-- liquibase formatted sql
-- changeset HALO:1764324643444 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_es_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_es_seq.sql:null:7565360ac96755f3e5e646611ccec9419f0774b2:create

grant alter on halo.gom_es_seq to halodb;

grant select on halo.gom_es_seq to halodb;

-- grant select on halo.gom_es_seq to insiferoot;

