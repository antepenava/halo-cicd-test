-- liquibase formatted sql
-- changeset HALODB:1764325002536 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_e2br3_g_k_2_3_r.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_e2br3_g_k_2_3_r.sql:null:56acd97f122a82487117b88840884294efd98bdf:create

grant delete on halodb.vw_gom_e2br3_g_k_2_3_r to halo;

grant insert on halodb.vw_gom_e2br3_g_k_2_3_r to halo;

grant select on halodb.vw_gom_e2br3_g_k_2_3_r to halo with grant option;

grant select on halodb.vw_gom_e2br3_g_k_2_3_r to interface_datamart with grant option;

-- grant select on halodb.vw_gom_e2br3_g_k_2_3_r to utplsql3;

grant update on halodb.vw_gom_e2br3_g_k_2_3_r to halo;

