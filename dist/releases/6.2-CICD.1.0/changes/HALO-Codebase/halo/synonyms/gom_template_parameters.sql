-- liquibase formatted sql
-- changeset HALO:1764328977573 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_template_parameters.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_template_parameters.sql:null:4f53f16e3d5598cfbc77d693384d65e5a9926bf7:create

create or replace editionable synonym halo.gom_template_parameters for halodb.vw_gom_template_parameters;

