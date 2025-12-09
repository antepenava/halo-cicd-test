-- liquibase formatted sql
-- changeset HALODB:1764246589565 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_lk_org_name_suffix.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_lk_org_name_suffix.sql:null:a060bfe27a48315269b82fdd8fb5ebd5390ad3fe:create

grant delete on halodb.vw_lk_org_name_suffix to halo;

grant insert on halodb.vw_lk_org_name_suffix to halo;

grant select on halodb.vw_lk_org_name_suffix to halo with grant option;

grant select on halodb.vw_lk_org_name_suffix to interface_datamart with grant option;

grant update on halodb.vw_lk_org_name_suffix to halo;

