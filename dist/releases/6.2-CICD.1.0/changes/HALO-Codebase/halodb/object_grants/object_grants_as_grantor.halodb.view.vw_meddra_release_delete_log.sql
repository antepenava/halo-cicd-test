-- liquibase formatted sql
-- changeset HALODB:1764246591366 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_meddra_release_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_meddra_release_delete_log.sql:null:7e3318c9574ec3bfac6a7bbc7f152664aed69254:create

grant delete on halodb.vw_meddra_release_delete_log to halo;

grant insert on halodb.vw_meddra_release_delete_log to halo;

grant select on halodb.vw_meddra_release_delete_log to halo with grant option;

grant select on halodb.vw_meddra_release_delete_log to interface_datamart with grant option;

grant update on halodb.vw_meddra_release_delete_log to halo;

