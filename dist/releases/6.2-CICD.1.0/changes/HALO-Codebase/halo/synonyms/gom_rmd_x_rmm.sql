-- liquibase formatted sql
-- changeset HALO:1764328976126 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_rmd_x_rmm.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_rmd_x_rmm.sql:null:afae9908bb7f01046867361ee459e292791dec92:create

create or replace editionable synonym halo.gom_rmd_x_rmm for halodb.vw_gom_rmd_x_rmm;

