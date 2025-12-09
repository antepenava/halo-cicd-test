-- liquibase formatted sql
-- changeset HALODB:1764246595445 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mir_psr_participating_country.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mir_psr_participating_country.sql:null:be4fcbcc85fdf68cd21817591a8abc3168ef8ac0:create

grant delete on halodb.vw_mir_psr_participating_country to halo;

grant insert on halodb.vw_mir_psr_participating_country to halo;

grant select on halodb.vw_mir_psr_participating_country to halo with grant option;

grant select on halodb.vw_mir_psr_participating_country to interface_datamart with grant option;

grant update on halodb.vw_mir_psr_participating_country to halo;

