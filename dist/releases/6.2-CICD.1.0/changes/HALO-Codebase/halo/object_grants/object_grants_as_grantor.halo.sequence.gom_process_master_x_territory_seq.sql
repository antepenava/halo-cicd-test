-- liquibase formatted sql
-- changeset HALO:1764324644719 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_process_master_x_territory_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_process_master_x_territory_seq.sql:null:b6936bd3dd3f8fec78e301188050a086a04abd2a:create

grant alter on halo.gom_process_master_x_territory_seq to halodb;

grant select on halo.gom_process_master_x_territory_seq to halodb;

-- grant select on halo.gom_process_master_x_territory_seq to insiferoot;

