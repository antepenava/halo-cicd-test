-- liquibase formatted sql
-- changeset HALO:1764328964208 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_data_load_templates.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_data_load_templates.sql:null:d562b1e5cb54231dcfce8be841a2dbdac66e6665:create

create or replace editionable synonym halo.gom_data_load_templates for halodb.vw_gom_data_load_templates;

