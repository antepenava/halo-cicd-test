-- liquibase formatted sql
-- changeset HALODB:1764246582773 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_process_review_comments.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_process_review_comments.sql:null:83a7412c54ff36d38819f4bde0eb662949c0001c:create

grant delete on halodb.vw_gom_process_review_comments to halo;

grant insert on halodb.vw_gom_process_review_comments to halo;

grant select on halodb.vw_gom_process_review_comments to halo with grant option;

grant select on halodb.vw_gom_process_review_comments to interface_datamart with grant option;

grant update on halodb.vw_gom_process_review_comments to halo;

