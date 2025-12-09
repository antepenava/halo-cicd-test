-- liquibase formatted sql
-- changeset HALODB:1764246575479 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_dev_mfr_inv.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_dev_mfr_inv.sql:null:ee77d38597bb7cc386c5291bfb283f789b974c2e:create

grant delete on halodb.vw_gom_dev_mfr_inv to halo;

grant insert on halodb.vw_gom_dev_mfr_inv to halo;

grant select on halodb.vw_gom_dev_mfr_inv to halo;

grant select on halodb.vw_gom_dev_mfr_inv to interface_datamart with grant option;

grant update on halodb.vw_gom_dev_mfr_inv to halo;

