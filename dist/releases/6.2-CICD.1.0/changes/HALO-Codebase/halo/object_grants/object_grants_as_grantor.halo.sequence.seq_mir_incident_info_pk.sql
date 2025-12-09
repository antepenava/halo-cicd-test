-- liquibase formatted sql
-- changeset HALO:1764324660412 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mir_incident_info_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mir_incident_info_pk.sql:null:a3a47ba642798ee014ad4faeb94c902bf3cc47ea:create

grant alter on halo.seq_mir_incident_info_pk to halodb;

grant select on halo.seq_mir_incident_info_pk to halodb;

-- grant select on halo.seq_mir_incident_info_pk to insiferoot;

