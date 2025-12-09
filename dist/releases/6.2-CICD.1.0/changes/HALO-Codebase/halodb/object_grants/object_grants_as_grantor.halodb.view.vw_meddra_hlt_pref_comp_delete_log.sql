-- liquibase formatted sql
-- changeset HALODB:1764246590877 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_meddra_hlt_pref_comp_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_meddra_hlt_pref_comp_delete_log.sql:null:ffcf520fb1472d5aaadb6bae17d436cbf8f98f0f:create

grant delete on halodb.vw_meddra_hlt_pref_comp_delete_log to halo;

grant insert on halodb.vw_meddra_hlt_pref_comp_delete_log to halo;

grant select on halodb.vw_meddra_hlt_pref_comp_delete_log to halo with grant option;

grant select on halodb.vw_meddra_hlt_pref_comp_delete_log to interface_datamart with grant option;

grant update on halodb.vw_meddra_hlt_pref_comp_delete_log to halo;

