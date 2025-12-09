-- liquibase formatted sql
-- changeset HALO:1764328987803 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\meddra_tree.sql
-- sqlcl_snapshot src/database/halo/synonyms/meddra_tree.sql:null:3ae319869aff5f7dcb5a6e990a0ccfe3ed8486d0:create

create or replace editionable synonym halo.meddra_tree for halodb.vw_meddra_tree;

