-- liquibase formatted sql
-- changeset HALO:1764324646205 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_usergroup_x_tasks_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_usergroup_x_tasks_seq.sql:null:100ab10f02159d7219b4fbe0025acea7a80865ea:create

grant alter on halo.gom_usergroup_x_tasks_seq to halodb;

grant select on halo.gom_usergroup_x_tasks_seq to halodb;

-- grant select on halo.gom_usergroup_x_tasks_seq to insiferoot;

