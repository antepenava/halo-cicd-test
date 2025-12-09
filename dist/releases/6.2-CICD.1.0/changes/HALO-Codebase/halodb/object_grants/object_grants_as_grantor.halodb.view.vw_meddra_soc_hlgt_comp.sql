-- liquibase formatted sql
-- changeset HALODB:1764246592290 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_meddra_soc_hlgt_comp.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_meddra_soc_hlgt_comp.sql:null:cb285a277136ad403c6ecb22110e3d1791e21680:create

grant delete on halodb.vw_meddra_soc_hlgt_comp to halo;

grant insert on halodb.vw_meddra_soc_hlgt_comp to halo;

grant select on halodb.vw_meddra_soc_hlgt_comp to halo with grant option;

grant select on halodb.vw_meddra_soc_hlgt_comp to interface_datamart with grant option;

grant update on halodb.vw_meddra_soc_hlgt_comp to halo;

