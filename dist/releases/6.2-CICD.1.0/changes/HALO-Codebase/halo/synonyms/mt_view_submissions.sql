-- liquibase formatted sql
-- changeset HALO:1764328999114 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mt_view_submissions.sql
-- sqlcl_snapshot src/database/halo/synonyms/mt_view_submissions.sql:null:e573d89fb27e7c81a619331703ff31caacb1c305:create

create or replace editionable synonym halo.mt_view_submissions for halodb.vw_mt_view_submissions;

