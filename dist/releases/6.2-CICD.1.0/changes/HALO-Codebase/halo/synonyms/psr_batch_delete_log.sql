-- liquibase formatted sql
-- changeset HALO:1764328999910 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\psr_batch_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/psr_batch_delete_log.sql:null:fef7178d1e18994b958cd71d26f52e1c9dd9af80:create

create or replace editionable synonym halo.psr_batch_delete_log for halodb.vw_psr_batch_delete_log;

