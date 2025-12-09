-- liquibase formatted sql
-- changeset HALODB:1764246579053 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_e2br3_h_5_r.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_e2br3_h_5_r.sql:null:50d1037f9ec9c835019a5de531579db50a1c9d73:create

grant delete on halodb.vw_gom_e2br3_h_5_r to halo;

grant insert on halodb.vw_gom_e2br3_h_5_r to halo;

grant select on halodb.vw_gom_e2br3_h_5_r to halo with grant option;

grant select on halodb.vw_gom_e2br3_h_5_r to interface_datamart with grant option;

grant update on halodb.vw_gom_e2br3_h_5_r to halo;

