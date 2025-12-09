-- liquibase formatted sql
-- changeset HALO:1764246135910 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_tenants_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_tenants_seq.sql:null:e634f8f45926aea9022b0847a245bbd5bad9c171:create

grant select on halo.gom_tenants_seq to halodb;

