-- liquibase formatted sql
-- changeset HALODB:1764325001380 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_e2br3_d_10_7_1_r.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_e2br3_d_10_7_1_r.sql:null:b9259275ba26d53914e7fac189ae6e2d723abc64:create

grant delete on halodb.vw_gom_e2br3_d_10_7_1_r to halo;

grant insert on halodb.vw_gom_e2br3_d_10_7_1_r to halo;

grant select on halodb.vw_gom_e2br3_d_10_7_1_r to halo with grant option;

grant select on halodb.vw_gom_e2br3_d_10_7_1_r to interface_datamart with grant option;

-- grant select on halodb.vw_gom_e2br3_d_10_7_1_r to utplsql3;

grant update on halodb.vw_gom_e2br3_d_10_7_1_r to halo;

