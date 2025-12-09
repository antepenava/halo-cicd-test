-- liquibase formatted sql
-- changeset HALODB:1764325002726 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_e2br3_g_k_7_r.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_e2br3_g_k_7_r.sql:null:217919471e9eb8a2f022d65cd5e3e65a4165afca:create

grant delete on halodb.vw_gom_e2br3_g_k_7_r to halo;

grant insert on halodb.vw_gom_e2br3_g_k_7_r to halo;

grant select on halodb.vw_gom_e2br3_g_k_7_r to halo with grant option;

grant select on halodb.vw_gom_e2br3_g_k_7_r to interface_datamart with grant option;

-- grant select on halodb.vw_gom_e2br3_g_k_7_r to utplsql3;

grant update on halodb.vw_gom_e2br3_g_k_7_r to halo;

