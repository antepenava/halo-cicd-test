-- liquibase formatted sql
-- changeset HALODB:1764246585350 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_xsd.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_xsd.sql:null:f2b4f3033e17d2f25970cc5d1a9ea39023ec3461:create

grant delete on halodb.vw_gom_xsd to halo;

grant insert on halodb.vw_gom_xsd to halo;

grant select on halodb.vw_gom_xsd to halo with grant option;

grant select on halodb.vw_gom_xsd to interface_datamart with grant option;

grant update on halodb.vw_gom_xsd to halo;

