-- liquibase formatted sql
-- changeset HALODB:1764246591985 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_meddra_smq_content_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_meddra_smq_content_delete_log.sql:null:660a4a745ed2e3bac4979254f1d78db50b8ddcf0:create

grant delete on halodb.vw_meddra_smq_content_delete_log to halo;

grant insert on halodb.vw_meddra_smq_content_delete_log to halo;

grant select on halodb.vw_meddra_smq_content_delete_log to halo with grant option;

grant select on halodb.vw_meddra_smq_content_delete_log to interface_datamart with grant option;

grant update on halodb.vw_meddra_smq_content_delete_log to halo;

