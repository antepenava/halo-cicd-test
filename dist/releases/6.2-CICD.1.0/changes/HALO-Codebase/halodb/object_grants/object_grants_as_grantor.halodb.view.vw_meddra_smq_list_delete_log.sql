-- liquibase formatted sql
-- changeset HALODB:1764246592058 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_meddra_smq_list_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_meddra_smq_list_delete_log.sql:null:a287640c912db76fa8d763e942623b9e88ab7747:create

grant delete on halodb.vw_meddra_smq_list_delete_log to halo;

grant insert on halodb.vw_meddra_smq_list_delete_log to halo;

grant select on halodb.vw_meddra_smq_list_delete_log to halo with grant option;

grant select on halodb.vw_meddra_smq_list_delete_log to interface_datamart with grant option;

grant update on halodb.vw_meddra_smq_list_delete_log to halo;

