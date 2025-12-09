-- liquibase formatted sql
-- changeset HALO:1764328999791 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\psr_approval_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/psr_approval_delete_log.sql:null:3fbcd0b93859ad0439fd3db903dd35c03ee3d9dc:create

create or replace editionable synonym halo.psr_approval_delete_log for halodb.vw_psr_approval_delete_log;

