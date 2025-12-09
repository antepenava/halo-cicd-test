-- liquibase formatted sql
-- changeset HALODB:1764325000708 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_e2br3_c_1_10_r.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_e2br3_c_1_10_r.sql:null:fc9eae4d47941a5ed643db5cce20c75f620303c0:create

grant delete on halodb.vw_gom_e2br3_c_1_10_r to halo;

grant insert on halodb.vw_gom_e2br3_c_1_10_r to halo;

grant select on halodb.vw_gom_e2br3_c_1_10_r to halo with grant option;

grant select on halodb.vw_gom_e2br3_c_1_10_r to interface_datamart with grant option;

-- grant select on halodb.vw_gom_e2br3_c_1_10_r to utplsql3;

grant update on halodb.vw_gom_e2br3_c_1_10_r to halo;

