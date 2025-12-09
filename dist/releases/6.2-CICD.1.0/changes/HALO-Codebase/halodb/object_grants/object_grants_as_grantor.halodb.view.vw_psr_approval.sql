-- liquibase formatted sql
-- changeset HALODB:1764246599539 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_psr_approval.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_psr_approval.sql:null:92f641183c8e311dd36db536827509053507edee:create

grant delete on halodb.vw_psr_approval to halo;

grant insert on halodb.vw_psr_approval to halo;

grant select on halodb.vw_psr_approval to halo with grant option;

grant select on halodb.vw_psr_approval to interface_datamart with grant option;

grant update on halodb.vw_psr_approval to halo;

