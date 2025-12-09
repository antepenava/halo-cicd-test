-- liquibase formatted sql
-- changeset HALO:1764324641102 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.defective_incident_pk_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.defective_incident_pk_seq.sql:null:8d22327c55bb504fcd2343567162c84d7e96d3fd:create

grant alter on halo.defective_incident_pk_seq to halodb;

grant select on halo.defective_incident_pk_seq to halodb;

-- grant select on halo.defective_incident_pk_seq to insiferoot;

