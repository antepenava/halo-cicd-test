-- liquibase formatted sql
-- changeset HALODB:1764246587117 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_imdrf.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_imdrf.sql:null:903f0a5dac646ef89b2d14265293867cba9657e3:create

grant delete on halodb.vw_imdrf to halo;

grant insert on halodb.vw_imdrf to halo;

grant select on halodb.vw_imdrf to halo with grant option;

grant select on halodb.vw_imdrf to interface_datamart with grant option;

grant update on halodb.vw_imdrf to halo;

