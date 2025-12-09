-- liquibase formatted sql
-- changeset HALO:1764328970299 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_es.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_es.sql:null:f4d5197016010f5026236e355a263de69e5e4421:create

create or replace editionable synonym halo.gom_es for halodb.vw_gom_es;

