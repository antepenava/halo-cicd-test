-- liquibase formatted sql
-- changeset HALODB:1764325001791 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_e2br3_d_8_r_substance.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_e2br3_d_8_r_substance.sql:null:b7cb96dda141ba26a75c484908354afa6d477e83:create

grant delete on halodb.vw_gom_e2br3_d_8_r_substance to halo;

grant insert on halodb.vw_gom_e2br3_d_8_r_substance to halo;

grant select on halodb.vw_gom_e2br3_d_8_r_substance to halo with grant option;

grant select on halodb.vw_gom_e2br3_d_8_r_substance to interface_datamart with grant option;

-- grant select on halodb.vw_gom_e2br3_d_8_r_substance to utplsql3;

grant update on halodb.vw_gom_e2br3_d_8_r_substance to halo;

