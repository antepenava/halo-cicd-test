-- liquibase formatted sql
-- changeset HALO:1764328975623 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_process_review_comments_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_process_review_comments_delete_log.sql:null:bc9c68e42a27502e5aa2caa0886fd20b9e60b1ff:create

create or replace editionable synonym halo.gom_process_review_comments_delete_log for halodb.vw_gom_process_review_comments_delete_log
;

