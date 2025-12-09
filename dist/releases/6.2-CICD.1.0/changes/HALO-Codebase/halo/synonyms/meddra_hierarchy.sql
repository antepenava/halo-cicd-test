-- liquibase formatted sql
-- changeset HALO:1764328984316 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\meddra_hierarchy.sql
-- sqlcl_snapshot src/database/halo/synonyms/meddra_hierarchy.sql:null:ea725bee8eaef1e0596683ea60947914d8b5d066:create

create or replace editionable synonym halo.meddra_hierarchy for halodb.vw_meddra_hierarchy;

