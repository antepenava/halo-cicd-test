-- liquibase formatted sql
-- changeset HALODB:1764325002304 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_e2br3_f_r.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_e2br3_f_r.sql:null:9cf46839cc1f81574c5e2db6effc8d94ae712894:create

grant delete on halodb.vw_gom_e2br3_f_r to halo;

grant insert on halodb.vw_gom_e2br3_f_r to halo;

grant select on halodb.vw_gom_e2br3_f_r to halo with grant option;

grant select on halodb.vw_gom_e2br3_f_r to interface_datamart with grant option;

-- grant select on halodb.vw_gom_e2br3_f_r to utplsql3;

grant update on halodb.vw_gom_e2br3_f_r to halo;

