-- liquibase formatted sql
-- changeset HALODB:1764325001706 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_e2br3_d_8_r.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_e2br3_d_8_r.sql:null:867dcd32f46aaff278027a57bf6e694039f34275:create

grant delete on halodb.vw_gom_e2br3_d_8_r to halo;

grant insert on halodb.vw_gom_e2br3_d_8_r to halo;

grant select on halodb.vw_gom_e2br3_d_8_r to halo with grant option;

grant select on halodb.vw_gom_e2br3_d_8_r to interface_datamart with grant option;

-- grant select on halodb.vw_gom_e2br3_d_8_r to utplsql3;

grant update on halodb.vw_gom_e2br3_d_8_r to halo;

