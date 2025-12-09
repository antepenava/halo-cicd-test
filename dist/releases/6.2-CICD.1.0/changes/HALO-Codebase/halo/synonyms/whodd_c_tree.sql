-- liquibase formatted sql
-- changeset HALO:1764329006504 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_c_tree.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_c_tree.sql:null:33f9843d7c5bdebd7238b05ab7b0d17d603a1c4d:create

create or replace editionable synonym halo.whodd_c_tree for halodb.vw_whodd_c_tree;

