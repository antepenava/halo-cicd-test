-- liquibase formatted sql
-- changeset HALO:1764328986702 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\meddra_smq_content.sql
-- sqlcl_snapshot src/database/halo/synonyms/meddra_smq_content.sql:null:649c5b8b930c8fb0b4f7be77c8a01842c4b878d0:create

create or replace editionable synonym halo.meddra_smq_content for halodb.vw_meddra_smq_content;

