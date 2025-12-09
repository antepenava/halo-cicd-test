-- liquibase formatted sql
-- changeset HALODB:1764246589614 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_lk_org_type_ext.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_lk_org_type_ext.sql:null:2edeb56778e6af157ae6827951f1d4a84db32593:create

grant delete on halodb.vw_lk_org_type_ext to halo;

grant insert on halodb.vw_lk_org_type_ext to halo;

grant select on halodb.vw_lk_org_type_ext to halo with grant option;

grant select on halodb.vw_lk_org_type_ext to interface_datamart with grant option;

grant update on halodb.vw_lk_org_type_ext to halo;

