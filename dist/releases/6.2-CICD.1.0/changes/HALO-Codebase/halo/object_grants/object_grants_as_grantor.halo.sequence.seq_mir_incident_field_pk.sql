-- liquibase formatted sql
-- changeset HALO:1764324660364 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mir_incident_field_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mir_incident_field_pk.sql:null:08e3fc994c97ac59ae9f49b7e7aaaad2325f92fc:create

grant alter on halo.seq_mir_incident_field_pk to halodb;

grant select on halo.seq_mir_incident_field_pk to halodb;

-- grant select on halo.seq_mir_incident_field_pk to insiferoot;

