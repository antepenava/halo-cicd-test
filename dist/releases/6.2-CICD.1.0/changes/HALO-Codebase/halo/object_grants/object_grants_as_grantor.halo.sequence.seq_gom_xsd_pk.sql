-- liquibase formatted sql
-- changeset HALO:1764246144908 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_gom_xsd_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_gom_xsd_pk.sql:null:3d2ece38fca38b231cd3abbc9d15428c8b60916e:create

grant select on halo.seq_gom_xsd_pk to halodb;

