-- liquibase formatted sql
-- changeset HALODB:1764246590662 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_meddra_hlgt_hlt_comp.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_meddra_hlgt_hlt_comp.sql:null:6b31871e9bf559a078293510b1d94656990a39e5:create

grant delete on halodb.vw_meddra_hlgt_hlt_comp to halo;

grant insert on halodb.vw_meddra_hlgt_hlt_comp to halo;

grant select on halodb.vw_meddra_hlgt_hlt_comp to halo with grant option;

grant select on halodb.vw_meddra_hlgt_hlt_comp to interface_datamart with grant option;

grant update on halodb.vw_meddra_hlgt_hlt_comp to halo;

