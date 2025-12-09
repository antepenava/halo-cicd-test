-- liquibase formatted sql
-- changeset HALO:1764324645166 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_rmd_x_rmm_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_rmd_x_rmm_seq.sql:null:36cf7a85e2dbd9363da38e762e6982ca3c1438b3:create

grant alter on halo.gom_rmd_x_rmm_seq to halodb;

grant select on halo.gom_rmd_x_rmm_seq to halodb;

-- grant select on halo.gom_rmd_x_rmm_seq to insiferoot;

