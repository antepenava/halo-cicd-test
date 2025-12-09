-- liquibase formatted sql
-- changeset HALODB:1764246584729 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_wf_load.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_wf_load.sql:null:09248b8ff7f5533b6f5f42ec70e317c63df46b84:create

grant delete on halodb.vw_gom_wf_load to halo;

grant insert on halodb.vw_gom_wf_load to halo;

grant select on halodb.vw_gom_wf_load to halo with grant option;

grant select on halodb.vw_gom_wf_load to interface_datamart with grant option;

grant update on halodb.vw_gom_wf_load to halo;

