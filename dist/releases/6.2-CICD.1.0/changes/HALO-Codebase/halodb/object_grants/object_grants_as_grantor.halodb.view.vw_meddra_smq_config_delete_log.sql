-- liquibase formatted sql
-- changeset HALODB:1764246591908 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_meddra_smq_config_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_meddra_smq_config_delete_log.sql:null:6fe5cb221e343d146bf3d72f926bfa0a44ff56c8:create

grant delete on halodb.vw_meddra_smq_config_delete_log to halo;

grant insert on halodb.vw_meddra_smq_config_delete_log to halo;

grant select on halodb.vw_meddra_smq_config_delete_log to halo with grant option;

grant select on halodb.vw_meddra_smq_config_delete_log to interface_datamart with grant option;

grant update on halodb.vw_meddra_smq_config_delete_log to halo;

