-- liquibase formatted sql
-- changeset HALO:1764328986770 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\meddra_smq_content_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/meddra_smq_content_delete_log.sql:null:7b87ce1b783ee43c339413436a8d0a88cc85e6fd:create

create or replace editionable synonym halo.meddra_smq_content_delete_log for halodb.vw_meddra_smq_content_delete_log;

