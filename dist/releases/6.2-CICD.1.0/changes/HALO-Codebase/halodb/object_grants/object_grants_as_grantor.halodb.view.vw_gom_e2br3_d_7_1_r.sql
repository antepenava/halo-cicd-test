-- liquibase formatted sql
-- changeset HALODB:1764325001625 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_e2br3_d_7_1_r.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_e2br3_d_7_1_r.sql:null:1cd140551ef725073e5f204a622f01fe8c97471f:create

grant delete on halodb.vw_gom_e2br3_d_7_1_r to halo;

grant insert on halodb.vw_gom_e2br3_d_7_1_r to halo;

grant select on halodb.vw_gom_e2br3_d_7_1_r to halo with grant option;

grant select on halodb.vw_gom_e2br3_d_7_1_r to interface_datamart with grant option;

-- grant select on halodb.vw_gom_e2br3_d_7_1_r to utplsql3;

grant update on halodb.vw_gom_e2br3_d_7_1_r to halo;

