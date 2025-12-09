-- liquibase formatted sql
-- changeset HALO:1764324641205 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_activity_reg_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_activity_reg_seq.sql:null:0613776b689507d428ae03a77e76def2f45c13d1:create

grant alter on halo.gom_activity_reg_seq to halodb;

grant select on halo.gom_activity_reg_seq to halodb;

-- grant select on halo.gom_activity_reg_seq to insiferoot;

