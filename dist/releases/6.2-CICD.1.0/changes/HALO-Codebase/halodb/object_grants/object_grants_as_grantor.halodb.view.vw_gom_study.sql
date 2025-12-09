-- liquibase formatted sql
-- changeset HALODB:1764246583664 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_study.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_study.sql:null:c84e8a46f7437a6a5df3fed7ae57321ab0238652:create

grant delete on halodb.vw_gom_study to halo;

grant insert on halodb.vw_gom_study to halo;

grant select on halodb.vw_gom_study to halo;

grant select on halodb.vw_gom_study to interface_datamart with grant option;

grant update on halodb.vw_gom_study to halo;

