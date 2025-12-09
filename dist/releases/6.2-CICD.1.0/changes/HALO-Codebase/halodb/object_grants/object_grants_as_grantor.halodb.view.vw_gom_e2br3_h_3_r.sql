-- liquibase formatted sql
-- changeset HALODB:1764325003158 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_e2br3_h_3_r.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_e2br3_h_3_r.sql:null:0df23982015945e790dd8456f2a62162fa875790:create

grant delete on halodb.vw_gom_e2br3_h_3_r to halo;

grant insert on halodb.vw_gom_e2br3_h_3_r to halo;

grant select on halodb.vw_gom_e2br3_h_3_r to halo with grant option;

grant select on halodb.vw_gom_e2br3_h_3_r to interface_datamart with grant option;

-- grant select on halodb.vw_gom_e2br3_h_3_r to utplsql3;

grant update on halodb.vw_gom_e2br3_h_3_r to halo;

