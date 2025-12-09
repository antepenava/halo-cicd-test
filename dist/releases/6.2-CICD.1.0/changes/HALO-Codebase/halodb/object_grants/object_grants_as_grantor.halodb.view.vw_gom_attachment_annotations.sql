-- liquibase formatted sql
-- changeset HALODB:1764246574089 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_attachment_annotations.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_attachment_annotations.sql:null:3cc81695adda379991a39676ab04b2f36d964092:create

grant delete on halodb.vw_gom_attachment_annotations to halo;

grant insert on halodb.vw_gom_attachment_annotations to halo;

grant select on halodb.vw_gom_attachment_annotations to halo with grant option;

grant select on halodb.vw_gom_attachment_annotations to interface_datamart with grant option;

grant update on halodb.vw_gom_attachment_annotations to halo;

