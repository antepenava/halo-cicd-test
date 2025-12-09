-- liquibase formatted sql
-- changeset HALO:1764324645529 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_schedule_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_schedule_seq.sql:null:2a08da1181ae1636d155ebfe37cda2d88c52b43c:create

grant alter on halo.gom_schedule_seq to halodb;

grant select on halo.gom_schedule_seq to halodb;

-- grant select on halo.gom_schedule_seq to insiferoot;

