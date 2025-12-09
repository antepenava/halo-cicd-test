-- liquibase formatted sql
-- changeset HALODB:1764246578086 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_e2br3_e_mig_gtt.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_e2br3_e_mig_gtt.sql:null:2cc912364f97fe53a6af775d30b2a67647be1c02:create

grant delete on halodb.vw_gom_e2br3_e_mig_gtt to halo;

grant insert on halodb.vw_gom_e2br3_e_mig_gtt to halo;

grant select on halodb.vw_gom_e2br3_e_mig_gtt to halo with grant option;

grant select on halodb.vw_gom_e2br3_e_mig_gtt to interface_datamart with grant option;

grant update on halodb.vw_gom_e2br3_e_mig_gtt to halo;

