-- liquibase formatted sql
-- changeset HALO:1764324645475 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_schedule_instances_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_schedule_instances_seq.sql:null:cabd9671ccaaeb153c1209e3eac757f0485db8b9:create

grant alter on halo.gom_schedule_instances_seq to halodb;

grant select on halo.gom_schedule_instances_seq to halodb;

-- grant select on halo.gom_schedule_instances_seq to insiferoot;

