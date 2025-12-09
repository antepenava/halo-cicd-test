-- liquibase formatted sql
-- changeset HALODB:1764325003106 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_e2br3_h.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_e2br3_h.sql:null:82151c36e40320a342cbd5741e27480e417681dd:create

grant delete on halodb.vw_gom_e2br3_h to halo;

grant insert on halodb.vw_gom_e2br3_h to halo;

grant select on halodb.vw_gom_e2br3_h to halo with grant option;

grant select on halodb.vw_gom_e2br3_h to interface_datamart with grant option;

-- grant select on halodb.vw_gom_e2br3_h to utplsql3;

grant update on halodb.vw_gom_e2br3_h to halo;

