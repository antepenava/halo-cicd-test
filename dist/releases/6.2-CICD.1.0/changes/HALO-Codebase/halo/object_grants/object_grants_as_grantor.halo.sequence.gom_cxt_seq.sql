-- liquibase formatted sql
-- changeset HALO:1764324641856 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_cxt_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_cxt_seq.sql:null:54dec828c375bc2f1b682cb43db952b2ed6b5403:create

grant alter on halo.gom_cxt_seq to halodb;

grant select on halo.gom_cxt_seq to halodb;

-- grant select on halo.gom_cxt_seq to insiferoot;

