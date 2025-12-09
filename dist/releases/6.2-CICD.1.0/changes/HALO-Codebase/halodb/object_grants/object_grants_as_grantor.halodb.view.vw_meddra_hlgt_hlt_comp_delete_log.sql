-- liquibase formatted sql
-- changeset HALODB:1764246590708 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_meddra_hlgt_hlt_comp_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_meddra_hlgt_hlt_comp_delete_log.sql:null:6d70a17143af52c5fd53ac91600d99c9790f2e5e:create

grant delete on halodb.vw_meddra_hlgt_hlt_comp_delete_log to halo;

grant insert on halodb.vw_meddra_hlgt_hlt_comp_delete_log to halo;

grant select on halodb.vw_meddra_hlgt_hlt_comp_delete_log to halo with grant option;

grant select on halodb.vw_meddra_hlgt_hlt_comp_delete_log to interface_datamart with grant option;

grant update on halodb.vw_meddra_hlgt_hlt_comp_delete_log to halo;

