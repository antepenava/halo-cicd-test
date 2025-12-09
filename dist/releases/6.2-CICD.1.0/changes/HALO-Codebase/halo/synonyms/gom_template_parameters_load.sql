-- liquibase formatted sql
-- changeset HALO:1764328977710 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_template_parameters_load.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_template_parameters_load.sql:null:27c818c22acb88af12330f92150df206548f9fa8:create

create or replace editionable synonym halo.gom_template_parameters_load for halodb.vw_gom_template_parameters_load;

