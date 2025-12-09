-- liquibase formatted sql
-- changeset HALODB:1764246591038 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_meddra_intl_ord_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_meddra_intl_ord_delete_log.sql:null:0bf1d825e31e78c97f8faa9056ee2c9d6b0f53eb:create

grant delete on halodb.vw_meddra_intl_ord_delete_log to halo;

grant insert on halodb.vw_meddra_intl_ord_delete_log to halo;

grant select on halodb.vw_meddra_intl_ord_delete_log to halo with grant option;

grant select on halodb.vw_meddra_intl_ord_delete_log to interface_datamart with grant option;

grant update on halodb.vw_meddra_intl_ord_delete_log to halo;

