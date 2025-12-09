-- liquibase formatted sql
-- changeset HALODB:1764325001466 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_e2br3_d_10_8_r.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_e2br3_d_10_8_r.sql:null:341f90936094bff28c8264725d986a075a0f6688:create

grant delete on halodb.vw_gom_e2br3_d_10_8_r to halo;

grant insert on halodb.vw_gom_e2br3_d_10_8_r to halo;

grant select on halodb.vw_gom_e2br3_d_10_8_r to halo with grant option;

grant select on halodb.vw_gom_e2br3_d_10_8_r to interface_datamart with grant option;

-- grant select on halodb.vw_gom_e2br3_d_10_8_r to utplsql3;

grant update on halodb.vw_gom_e2br3_d_10_8_r to halo;

