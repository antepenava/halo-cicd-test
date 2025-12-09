-- liquibase formatted sql
-- changeset HALO:1764328985794 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\meddra_seq_hierarchy.sql
-- sqlcl_snapshot src/database/halo/synonyms/meddra_seq_hierarchy.sql:null:f2d11e6eaf9f1b8e92602302eca2454047ba6f16:create

create or replace editionable synonym halo.meddra_seq_hierarchy for halodb.vw_meddra_seq_hierarchy;

