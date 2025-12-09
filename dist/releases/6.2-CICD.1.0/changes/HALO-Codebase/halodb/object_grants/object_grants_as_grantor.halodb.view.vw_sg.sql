-- liquibase formatted sql
-- changeset HALODB:1764246600018 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_sg.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_sg.sql:null:8a26a84c6d0c0164c389a7a078d890e323f7200a:create

grant delete on halodb.vw_sg to halo;

grant insert on halodb.vw_sg to halo;

grant select on halodb.vw_sg to halo with grant option;

grant select on halodb.vw_sg to interface_datamart with grant option;

grant update on halodb.vw_sg to halo;

