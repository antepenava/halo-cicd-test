-- liquibase formatted sql
-- changeset HALO:1764328961340 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gmdn_term_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gmdn_term_delete_log.sql:null:4b086f186644d71ceeac1c0962241136a2823bce:create

create or replace editionable synonym halo.gmdn_term_delete_log for halodb.vw_gmdn_term_delete_log;

