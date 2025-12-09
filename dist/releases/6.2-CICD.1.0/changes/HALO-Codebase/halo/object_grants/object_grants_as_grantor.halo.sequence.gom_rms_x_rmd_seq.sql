-- liquibase formatted sql
-- changeset HALO:1764324645366 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_rms_x_rmd_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_rms_x_rmd_seq.sql:null:cf9b001c551bb607501efe1361afc3e6fa7f9a70:create

grant alter on halo.gom_rms_x_rmd_seq to halodb;

grant select on halo.gom_rms_x_rmd_seq to halodb;

-- grant select on halo.gom_rms_x_rmd_seq to insiferoot;

