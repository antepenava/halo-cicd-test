-- liquibase formatted sql
-- changeset HALO:1764246150330 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mir_incident_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mir_incident_delete_log_pk.sql:null:d785b0afb1262f351e9b64b2a1bd203ac6c1a26d:create

grant select on halo.seq_mir_incident_delete_log_pk to halodb;

