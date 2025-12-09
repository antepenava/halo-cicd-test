-- liquibase formatted sql
-- changeset HALODB:1764325002629 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_e2br3_g_k_4_r.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_e2br3_g_k_4_r.sql:null:1126fd2e6a4248ecd3d98f58879bf95f62243899:create

grant delete on halodb.vw_gom_e2br3_g_k_4_r to halo;

grant insert on halodb.vw_gom_e2br3_g_k_4_r to halo;

grant select on halodb.vw_gom_e2br3_g_k_4_r to halo with grant option;

grant select on halodb.vw_gom_e2br3_g_k_4_r to interface_datamart with grant option;

-- grant select on halodb.vw_gom_e2br3_g_k_4_r to utplsql3;

grant update on halodb.vw_gom_e2br3_g_k_4_r to halo;

