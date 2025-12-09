-- liquibase formatted sql
-- changeset HALO:1764324661681 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mir_psr_id_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mir_psr_id_pk.sql:null:b22a85b9e7e3fac45cee786b5180691a1694aabe:create

grant alter on halo.seq_mir_psr_id_pk to halodb;

grant select on halo.seq_mir_psr_id_pk to halodb;

-- grant select on halo.seq_mir_psr_id_pk to insiferoot;

