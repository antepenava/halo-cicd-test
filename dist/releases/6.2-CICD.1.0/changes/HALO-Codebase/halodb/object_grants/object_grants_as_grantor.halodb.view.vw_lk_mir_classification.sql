-- liquibase formatted sql
-- changeset HALODB:1764246587730 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_lk_mir_classification.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_lk_mir_classification.sql:null:7a94498283948c1eea8d2ca8dd997e9d9684b9bb:create

grant delete on halodb.vw_lk_mir_classification to halo;

grant insert on halodb.vw_lk_mir_classification to halo;

grant select on halodb.vw_lk_mir_classification to halo with grant option;

grant select on halodb.vw_lk_mir_classification to interface_datamart with grant option;

grant update on halodb.vw_lk_mir_classification to halo;

