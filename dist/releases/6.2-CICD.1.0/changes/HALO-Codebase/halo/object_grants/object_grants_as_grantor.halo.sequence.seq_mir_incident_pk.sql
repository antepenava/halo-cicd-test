-- liquibase formatted sql
-- changeset HALO:1764324660462 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mir_incident_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mir_incident_pk.sql:null:8c2cbf8ff0d6a375663ff22a920254aa1bd8c39a:create

grant alter on halo.seq_mir_incident_pk to halodb;

grant select on halo.seq_mir_incident_pk to halodb;

-- grant select on halo.seq_mir_incident_pk to insiferoot;

