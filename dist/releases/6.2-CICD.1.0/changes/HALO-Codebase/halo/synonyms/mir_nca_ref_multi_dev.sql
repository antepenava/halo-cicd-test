-- liquibase formatted sql
-- changeset HALO:1764328991471 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_nca_ref_multi_dev.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_nca_ref_multi_dev.sql:null:eb8dabcdcb4eaf200af0213155d6c14f79a31a0d:create

create or replace editionable synonym halo.mir_nca_ref_multi_dev for halodb.vw_mir_nca_ref_multi_dev;

