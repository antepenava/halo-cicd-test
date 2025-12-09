-- liquibase formatted sql
-- changeset HALO:1764328988466 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_contact_info_reporter_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_contact_info_reporter_delete_log.sql:null:9fe9d68f409be537b839e1bf722d67092f696817:create

create or replace editionable synonym halo.mir_contact_info_reporter_delete_log for halodb.vw_mir_contact_info_reporter_delete_log;

