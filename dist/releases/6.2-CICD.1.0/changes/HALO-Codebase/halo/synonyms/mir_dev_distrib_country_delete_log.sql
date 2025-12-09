-- liquibase formatted sql
-- changeset HALO:1764328988607 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_dev_distrib_country_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_dev_distrib_country_delete_log.sql:null:c7908a859316f9e4a41ad56b12768a09a9f3255f:create

create or replace editionable synonym halo.mir_dev_distrib_country_delete_log for halodb.vw_mir_dev_distrib_country_delete_log;

