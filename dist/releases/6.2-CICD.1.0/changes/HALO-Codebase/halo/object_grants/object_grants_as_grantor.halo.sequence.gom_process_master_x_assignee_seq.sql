-- liquibase formatted sql
-- changeset HALO:1764324644675 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_process_master_x_assignee_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_process_master_x_assignee_seq.sql:null:ac3fdbb760cbb6d79a3b25256ec1ceb16d9e134e:create

grant alter on halo.gom_process_master_x_assignee_seq to halodb;

grant select on halo.gom_process_master_x_assignee_seq to halodb;

-- grant select on halo.gom_process_master_x_assignee_seq to insiferoot;

