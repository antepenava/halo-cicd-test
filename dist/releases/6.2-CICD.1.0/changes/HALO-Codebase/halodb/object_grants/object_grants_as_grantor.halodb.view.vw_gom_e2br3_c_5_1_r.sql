-- liquibase formatted sql
-- changeset HALODB:1764246577014 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_e2br3_c_5_1_r.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_e2br3_c_5_1_r.sql:null:e4396bb41ed168cfe6e91e54d6de111f828d8b6c:create

grant delete on halodb.vw_gom_e2br3_c_5_1_r to halo;

grant insert on halodb.vw_gom_e2br3_c_5_1_r to halo;

grant select on halodb.vw_gom_e2br3_c_5_1_r to halo with grant option;

grant select on halodb.vw_gom_e2br3_c_5_1_r to interface_datamart with grant option;

grant update on halodb.vw_gom_e2br3_c_5_1_r to halo;

