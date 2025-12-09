-- liquibase formatted sql
-- changeset HALODB:1764329638128 stripComments:false  logicalFilePath:HALO-Codebase\halodb\synonyms\halo_db_log_syn.sql
-- sqlcl_snapshot src/database/halodb/synonyms/halo_db_log_syn.sql:null:bdfd2cd9581d9aeee1d83907888dd07383a309a5:create

create or replace editionable synonym halodb.halo_db_log_syn for halodb.halo_db_log_tbl_2025_11_28;

