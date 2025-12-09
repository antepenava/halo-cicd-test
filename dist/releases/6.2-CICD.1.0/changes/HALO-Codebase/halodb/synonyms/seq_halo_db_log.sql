-- liquibase formatted sql
-- changeset HALODB:1764329638195 stripComments:false  logicalFilePath:HALO-Codebase\halodb\synonyms\seq_halo_db_log.sql
-- sqlcl_snapshot src/database/halodb/synonyms/seq_halo_db_log.sql:null:dc20f95680c548bf039a1d91ba3116e55e5886be:create

create or replace editionable synonym halodb.seq_halo_db_log for halo.seq_halo_db_log;

