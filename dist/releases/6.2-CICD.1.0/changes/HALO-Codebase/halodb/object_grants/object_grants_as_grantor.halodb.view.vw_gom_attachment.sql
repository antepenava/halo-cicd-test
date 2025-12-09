-- liquibase formatted sql
-- changeset HALODB:1764324998385 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_attachment.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_attachment.sql:null:a0aaf841aa0bb253a4a92fde555a18f926efdc2f:create

grant delete on halodb.vw_gom_attachment to halo;

grant insert on halodb.vw_gom_attachment to halo;

grant select on halodb.vw_gom_attachment to halo with grant option;

grant select on halodb.vw_gom_attachment to interface_datamart with grant option;

-- grant select on halodb.vw_gom_attachment to utplsql3;

grant update on halodb.vw_gom_attachment to halo;

