-- liquibase formatted sql
-- changeset HALODB:1764246587963 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_lk_mir_device_operator.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_lk_mir_device_operator.sql:null:832b1cdd45c0481ebacf18ea13dd923dae5b401d:create

grant delete on halodb.vw_lk_mir_device_operator to halo;

grant insert on halodb.vw_lk_mir_device_operator to halo;

grant select on halodb.vw_lk_mir_device_operator to halo with grant option;

grant select on halodb.vw_lk_mir_device_operator to interface_datamart with grant option;

grant update on halodb.vw_lk_mir_device_operator to halo;

