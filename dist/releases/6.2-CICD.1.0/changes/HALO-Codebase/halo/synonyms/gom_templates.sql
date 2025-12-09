-- liquibase formatted sql
-- changeset HALO:1764328977781 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_templates.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_templates.sql:null:f3c18a73ea937cfbcb7aca78d8b3ef1ab601204f:create

create or replace editionable synonym halo.gom_templates for halodb.vw_gom_templates;

