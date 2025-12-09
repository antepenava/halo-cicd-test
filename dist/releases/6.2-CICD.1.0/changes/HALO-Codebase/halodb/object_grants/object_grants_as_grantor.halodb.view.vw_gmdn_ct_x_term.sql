-- liquibase formatted sql
-- changeset HALODB:1764246573435 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gmdn_ct_x_term.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gmdn_ct_x_term.sql:null:7680d47024a0cdcb76038e319af3acd7e6d8a582:create

grant delete on halodb.vw_gmdn_ct_x_term to halo;

grant insert on halodb.vw_gmdn_ct_x_term to halo;

grant select on halodb.vw_gmdn_ct_x_term to halo with grant option;

grant select on halodb.vw_gmdn_ct_x_term to interface_datamart with grant option;

grant update on halodb.vw_gmdn_ct_x_term to halo;

