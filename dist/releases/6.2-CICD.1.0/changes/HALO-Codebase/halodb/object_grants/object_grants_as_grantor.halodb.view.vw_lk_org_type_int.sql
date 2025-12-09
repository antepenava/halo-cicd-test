-- liquibase formatted sql
-- changeset HALODB:1764246589661 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_lk_org_type_int.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_lk_org_type_int.sql:null:a11181266696d4ebf7304de359d43b17b35bb511:create

grant delete on halodb.vw_lk_org_type_int to halo;

grant insert on halodb.vw_lk_org_type_int to halo;

grant select on halodb.vw_lk_org_type_int to halo with grant option;

grant select on halodb.vw_lk_org_type_int to interface_datamart with grant option;

grant update on halodb.vw_lk_org_type_int to halo;

