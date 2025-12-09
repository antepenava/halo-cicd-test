-- liquibase formatted sql
-- changeset HALODB:1764325001337 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_e2br3_d.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_e2br3_d.sql:null:bacaadd169b86882216a3dd136630df67536556e:create

grant delete on halodb.vw_gom_e2br3_d to halo;

grant insert on halodb.vw_gom_e2br3_d to halo;

grant select on halodb.vw_gom_e2br3_d to halo with grant option;

grant select on halodb.vw_gom_e2br3_d to interface_datamart with grant option;

-- grant select on halodb.vw_gom_e2br3_d to utplsql3;

grant update on halodb.vw_gom_e2br3_d to halo;

