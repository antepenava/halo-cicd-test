-- liquibase formatted sql
-- changeset HALODB:1764246592333 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_meddra_soc_hlgt_comp_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_meddra_soc_hlgt_comp_delete_log.sql:null:d3d7266ec9b92fc00bde240be7e274340add03e7:create

grant delete on halodb.vw_meddra_soc_hlgt_comp_delete_log to halo;

grant insert on halodb.vw_meddra_soc_hlgt_comp_delete_log to halo;

grant select on halodb.vw_meddra_soc_hlgt_comp_delete_log to halo with grant option;

grant select on halodb.vw_meddra_soc_hlgt_comp_delete_log to interface_datamart with grant option;

grant update on halodb.vw_meddra_soc_hlgt_comp_delete_log to halo;

