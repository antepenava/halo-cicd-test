-- liquibase formatted sql
-- changeset HALODB:1764246573568 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gmdn_term.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gmdn_term.sql:null:9536fa43dc501b6c21a61d04ce64e30e767a99cb:create

grant delete on halodb.vw_gmdn_term to halo;

grant insert on halodb.vw_gmdn_term to halo;

grant select on halodb.vw_gmdn_term to halo with grant option;

grant select on halodb.vw_gmdn_term to interface_datamart with grant option;

grant update on halodb.vw_gmdn_term to halo;

