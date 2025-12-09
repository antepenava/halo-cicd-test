-- liquibase formatted sql
-- changeset HALO:1764324643485 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_event_listedness_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_event_listedness_seq.sql:null:e8f037cdbe966519380aae6a01557b583b2adad4:create

grant alter on halo.gom_event_listedness_seq to halodb;

grant select on halo.gom_event_listedness_seq to halodb;

-- grant select on halo.gom_event_listedness_seq to insiferoot;

