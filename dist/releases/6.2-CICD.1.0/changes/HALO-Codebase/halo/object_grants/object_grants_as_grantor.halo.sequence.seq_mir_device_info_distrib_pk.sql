-- liquibase formatted sql
-- changeset HALO:1764324659710 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mir_device_info_distrib_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mir_device_info_distrib_pk.sql:null:5c8925569a880ec175322d603058bed901cb5e81:create

grant alter on halo.seq_mir_device_info_distrib_pk to halodb;

grant select on halo.seq_mir_device_info_distrib_pk to halodb;

-- grant select on halo.seq_mir_device_info_distrib_pk to insiferoot;

