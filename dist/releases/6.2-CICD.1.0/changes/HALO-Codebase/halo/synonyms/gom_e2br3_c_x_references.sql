-- liquibase formatted sql
-- changeset HALO:1764328967097 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_e2br3_c_x_references.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_e2br3_c_x_references.sql:null:7ff68c001b28e0d3139ea772a5153ab5963c8fa4:create

create or replace editionable synonym halo.gom_e2br3_c_x_references for halodb.vw_gom_e2br3_c_x_references;

