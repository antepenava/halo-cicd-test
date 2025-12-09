-- liquibase formatted sql
-- changeset HALODB:1764246575644 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_dev_si_period.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_dev_si_period.sql:null:7e65beeb54801176d2563a06fdc124c1964e31f2:create

grant delete on halodb.vw_gom_dev_si_period to halo;

grant insert on halodb.vw_gom_dev_si_period to halo;

grant select on halodb.vw_gom_dev_si_period to halo with grant option;

grant select on halodb.vw_gom_dev_si_period to interface_datamart with grant option;

grant update on halodb.vw_gom_dev_si_period to halo;

