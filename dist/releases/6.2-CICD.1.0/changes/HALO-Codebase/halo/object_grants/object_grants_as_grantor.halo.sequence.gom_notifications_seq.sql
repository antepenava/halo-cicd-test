-- liquibase formatted sql
-- changeset HALO:1764324644152 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_notifications_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_notifications_seq.sql:null:3c99013c97ec9d1726cb7333d2d8d4b421820a1c:create

grant alter on halo.gom_notifications_seq to halodb;

grant select on halo.gom_notifications_seq to halodb;

-- grant select on halo.gom_notifications_seq to insiferoot;

