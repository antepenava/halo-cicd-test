-- liquibase formatted sql
-- changeset HALODB:1764246575558 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_dev_mfr_inv_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_dev_mfr_inv_delete_log.sql:null:6f18e2c4d3572bb259d6afa00cc31d41a27669c4:create

grant delete on halodb.vw_gom_dev_mfr_inv_delete_log to halo;

grant insert on halodb.vw_gom_dev_mfr_inv_delete_log to halo;

grant select on halodb.vw_gom_dev_mfr_inv_delete_log to halo;

grant select on halodb.vw_gom_dev_mfr_inv_delete_log to interface_datamart with grant option;

grant update on halodb.vw_gom_dev_mfr_inv_delete_log to halo;

