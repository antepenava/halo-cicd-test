-- liquibase formatted sql
-- changeset HALO:1764328981293 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\halodb_db_log_syn.sql
-- sqlcl_snapshot src/database/halo/synonyms/halodb_db_log_syn.sql:null:20d84fce7dac4b3aec1532f46b2ab246cb49c092:create

create or replace editionable synonym halo.halodb_db_log_syn for halodb.vw_halodb_db_log;

