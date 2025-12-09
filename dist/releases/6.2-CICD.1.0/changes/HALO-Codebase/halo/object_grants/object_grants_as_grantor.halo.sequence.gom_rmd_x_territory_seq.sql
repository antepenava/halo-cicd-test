-- liquibase formatted sql
-- changeset HALO:1764324645217 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_rmd_x_territory_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_rmd_x_territory_seq.sql:null:f2407c2965bea11b6f5b22366140e5bffddfdf2c:create

grant alter on halo.gom_rmd_x_territory_seq to halodb;

grant select on halo.gom_rmd_x_territory_seq to halodb;

-- grant select on halo.gom_rmd_x_territory_seq to insiferoot;

