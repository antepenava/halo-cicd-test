-- liquibase formatted sql
-- changeset HALO:1764324646752 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.id_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.id_seq.sql:null:0fc47987a1960d5360acd0029d3fa8521d47ccdc:create

grant alter on halo.id_seq to halodb;

grant select on halo.id_seq to halodb;

-- grant select on halo.id_seq to insiferoot;

