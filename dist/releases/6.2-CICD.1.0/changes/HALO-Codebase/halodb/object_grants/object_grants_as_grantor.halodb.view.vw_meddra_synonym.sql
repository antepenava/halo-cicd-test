-- liquibase formatted sql
-- changeset HALODB:1764246592469 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_meddra_synonym.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_meddra_synonym.sql:null:6ed1a1b5a977bd3b8d0c095d9aa913f6a923f896:create

grant delete on halodb.vw_meddra_synonym to halo;

grant insert on halodb.vw_meddra_synonym to halo;

grant select on halodb.vw_meddra_synonym to halo with grant option;

grant select on halodb.vw_meddra_synonym to interface_datamart with grant option;

grant update on halodb.vw_meddra_synonym to halo;

