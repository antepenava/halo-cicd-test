-- liquibase formatted sql
-- changeset HALODB:1764325001956 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_e2br3_d_9_4_r.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_e2br3_d_9_4_r.sql:null:e0a848982ef84b8648ce0e1769db80b81b2e25e6:create

grant delete on halodb.vw_gom_e2br3_d_9_4_r to halo;

grant insert on halodb.vw_gom_e2br3_d_9_4_r to halo;

grant select on halodb.vw_gom_e2br3_d_9_4_r to halo;

grant select on halodb.vw_gom_e2br3_d_9_4_r to interface_datamart with grant option;

-- grant select on halodb.vw_gom_e2br3_d_9_4_r to utplsql3;

grant update on halodb.vw_gom_e2br3_d_9_4_r to halo;

