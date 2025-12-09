-- liquibase formatted sql
-- changeset HALO:1764246133660 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_goals_performance_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_goals_performance_seq.sql:null:0510f4319943b7531a21af0b7074cd5983a8d978:create

grant alter on halo.gom_goals_performance_seq to halodb;

grant select on halo.gom_goals_performance_seq to halodb;

