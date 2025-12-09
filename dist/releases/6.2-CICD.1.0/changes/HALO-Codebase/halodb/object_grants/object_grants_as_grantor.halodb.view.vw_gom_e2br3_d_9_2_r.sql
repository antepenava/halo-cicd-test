-- liquibase formatted sql
-- changeset HALODB:1764325001871 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_e2br3_d_9_2_r.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_e2br3_d_9_2_r.sql:null:3e507b81242a51eec9c63fb0e3916f07846e054a:create

grant delete on halodb.vw_gom_e2br3_d_9_2_r to halo;

grant insert on halodb.vw_gom_e2br3_d_9_2_r to halo;

grant select on halodb.vw_gom_e2br3_d_9_2_r to halo with grant option;

grant select on halodb.vw_gom_e2br3_d_9_2_r to interface_datamart with grant option;

-- grant select on halodb.vw_gom_e2br3_d_9_2_r to utplsql3;

grant update on halodb.vw_gom_e2br3_d_9_2_r to halo;

