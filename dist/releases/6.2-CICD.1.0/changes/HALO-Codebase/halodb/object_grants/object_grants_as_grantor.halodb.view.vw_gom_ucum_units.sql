-- liquibase formatted sql
-- changeset HALODB:1764246584129 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_ucum_units.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_ucum_units.sql:null:123e6f41c3445a47a6a96754b3232116980bdcbd:create

grant select on halodb.vw_gom_ucum_units to halo;

grant select on halodb.vw_gom_ucum_units to interface_datamart with grant option;

