-- liquibase formatted sql
-- changeset HALODB:1764246582815 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_process_review_comments_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_process_review_comments_delete_log.sql:null:584f532b30744da57e9ea2ffb54e45d4bdbf1b32:create

grant delete on halodb.vw_gom_process_review_comments_delete_log to halo;

grant insert on halodb.vw_gom_process_review_comments_delete_log to halo;

grant select on halodb.vw_gom_process_review_comments_delete_log to halo with grant option;

grant select on halodb.vw_gom_process_review_comments_delete_log to interface_datamart with grant option;

grant update on halodb.vw_gom_process_review_comments_delete_log to halo;

