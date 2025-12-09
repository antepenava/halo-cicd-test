-- liquibase formatted sql
-- changeset HALODB:1764325000966 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_e2br3_c_2_r.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_e2br3_c_2_r.sql:null:8811e712fe69c98c03a96dd15a025f228602a8e7:create

grant delete on halodb.vw_gom_e2br3_c_2_r to halo;

grant insert on halodb.vw_gom_e2br3_c_2_r to halo;

grant select on halodb.vw_gom_e2br3_c_2_r to halo with grant option;

grant select on halodb.vw_gom_e2br3_c_2_r to interface_datamart with grant option;

-- grant select on halodb.vw_gom_e2br3_c_2_r to utplsql3;

grant update on halodb.vw_gom_e2br3_c_2_r to halo;

