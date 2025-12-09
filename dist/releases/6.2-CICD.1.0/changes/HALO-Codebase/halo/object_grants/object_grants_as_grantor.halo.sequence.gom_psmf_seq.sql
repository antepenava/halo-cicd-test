-- liquibase formatted sql
-- changeset HALO:1764324644915 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_psmf_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_psmf_seq.sql:null:de081976d978d1fcbc180cfcf3349684562c873e:create

grant alter on halo.gom_psmf_seq to halodb;

grant select on halo.gom_psmf_seq to halodb;

-- grant select on halo.gom_psmf_seq to insiferoot;

