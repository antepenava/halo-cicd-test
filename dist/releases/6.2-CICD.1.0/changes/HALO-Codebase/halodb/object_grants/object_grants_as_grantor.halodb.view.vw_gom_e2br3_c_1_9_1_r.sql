-- liquibase formatted sql
-- changeset HALODB:1764325000877 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_e2br3_c_1_9_1_r.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_e2br3_c_1_9_1_r.sql:null:b223278848d19e9383ca17464feca36268c7db8d:create

grant delete on halodb.vw_gom_e2br3_c_1_9_1_r to halo;

grant insert on halodb.vw_gom_e2br3_c_1_9_1_r to halo;

grant select on halodb.vw_gom_e2br3_c_1_9_1_r to halo with grant option;

grant select on halodb.vw_gom_e2br3_c_1_9_1_r to interface_datamart with grant option;

-- grant select on halodb.vw_gom_e2br3_c_1_9_1_r to utplsql3;

grant update on halodb.vw_gom_e2br3_c_1_9_1_r to halo;

