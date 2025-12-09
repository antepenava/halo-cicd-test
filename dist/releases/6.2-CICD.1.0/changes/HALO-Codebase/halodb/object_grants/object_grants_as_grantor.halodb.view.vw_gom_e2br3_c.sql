-- liquibase formatted sql
-- changeset HALODB:1764325000666 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_e2br3_c.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_e2br3_c.sql:null:31bbd76648a8a11c82bd42f2214b7baa317b0b6e:create

grant delete on halodb.vw_gom_e2br3_c to halo;

grant insert on halodb.vw_gom_e2br3_c to halo;

grant select on halodb.vw_gom_e2br3_c to halo with grant option;

grant select on halodb.vw_gom_e2br3_c to interface_datamart with grant option;

-- grant select on halodb.vw_gom_e2br3_c to utplsql3;

grant update on halodb.vw_gom_e2br3_c to halo;

