-- liquibase formatted sql
-- changeset HALO:1764329000216 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\sae_batch.sql
-- sqlcl_snapshot src/database/halo/synonyms/sae_batch.sql:null:42c9e59c6e8f290ae68d6b268da29ac3238abb77:create

create or replace editionable synonym halo.sae_batch for halodb.vw_sae_batch;

