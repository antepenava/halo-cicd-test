-- liquibase formatted sql
-- changeset HALODB:1764246588194 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_lk_mir_internal_outcome.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_lk_mir_internal_outcome.sql:null:ad6c2550e73ce242a92b8660adbdb03452f6782d:create

grant delete on halodb.vw_lk_mir_internal_outcome to halo;

grant insert on halodb.vw_lk_mir_internal_outcome to halo;

grant select on halodb.vw_lk_mir_internal_outcome to halo with grant option;

grant select on halodb.vw_lk_mir_internal_outcome to interface_datamart with grant option;

grant update on halodb.vw_lk_mir_internal_outcome to halo;

