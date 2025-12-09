-- liquibase formatted sql
-- changeset HALODB:1764246573311 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gmdn_ct.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gmdn_ct.sql:null:f43a632b776785c383a9e0f80f266fd8918d09fa:create

grant delete on halodb.vw_gmdn_ct to halo;

grant insert on halodb.vw_gmdn_ct to halo;

grant select on halodb.vw_gmdn_ct to halo with grant option;

grant select on halodb.vw_gmdn_ct to interface_datamart with grant option;

grant update on halodb.vw_gmdn_ct to halo;

