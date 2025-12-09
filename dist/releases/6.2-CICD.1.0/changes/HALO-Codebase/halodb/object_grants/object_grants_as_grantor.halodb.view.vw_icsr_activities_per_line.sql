-- liquibase formatted sql
-- changeset HALODB:1764246586421 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_icsr_activities_per_line.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_icsr_activities_per_line.sql:null:30ad22dc2d2e9fde56478ee98f95583e2414a04d:create

grant delete on halodb.vw_icsr_activities_per_line to halo;

grant insert on halodb.vw_icsr_activities_per_line to halo;

grant select on halodb.vw_icsr_activities_per_line to halo with grant option;

grant select on halodb.vw_icsr_activities_per_line to interface_datamart with grant option;

grant update on halodb.vw_icsr_activities_per_line to halo;

