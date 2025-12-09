-- liquibase formatted sql
-- changeset HALO:1764328979628 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_wf.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_wf.sql:null:b18e64b6a240127ba33539f18982d135d6c4279c:create

create or replace editionable synonym halo.gom_wf for halodb.vw_gom_wf;

