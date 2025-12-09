-- liquibase formatted sql
-- changeset HALO:1764328973661 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_orgentity_x_orgentity.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_orgentity_x_orgentity.sql:null:bdcd5ecf3db58c76107f9f95a31b3e4b182b4987:create

create or replace editionable synonym halo.gom_orgentity_x_orgentity for halodb.vw_gom_orgentity_x_orgentity;

