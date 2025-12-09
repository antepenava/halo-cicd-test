-- liquibase formatted sql
-- changeset HALO:1764324646114 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_user_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_user_seq.sql:null:89623238bde493e5ce44991ad7576f77e412192b:create

grant alter on halo.gom_user_seq to halodb;

grant select on halo.gom_user_seq to halodb;

-- grant select on halo.gom_user_seq to insiferoot;

