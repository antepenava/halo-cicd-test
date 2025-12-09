-- liquibase formatted sql
-- changeset HALODB:1764246588068 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_lk_mir_gender.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_lk_mir_gender.sql:null:192d8eb066c0cae84a07f8b9388e520b637e70c5:create

grant delete on halodb.vw_lk_mir_gender to halo;

grant insert on halodb.vw_lk_mir_gender to halo;

grant select on halodb.vw_lk_mir_gender to halo with grant option;

grant select on halodb.vw_lk_mir_gender to interface_datamart with grant option;

grant update on halodb.vw_lk_mir_gender to halo;

