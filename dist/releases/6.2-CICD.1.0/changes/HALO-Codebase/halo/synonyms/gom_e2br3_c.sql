-- liquibase formatted sql
-- changeset HALO:1764328966237 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_e2br3_c.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_e2br3_c.sql:null:d376ba55d44f69eaa12c6dd3e979528110ed9032:create

create or replace editionable synonym halo.gom_e2br3_c for halodb.vw_gom_e2br3_c;

