-- liquibase formatted sql
-- changeset HALODB:1764246581790 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_pdf_annotations.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_pdf_annotations.sql:null:931f620f76922f98a0fb6dbaa4f0645d956f44cd:create

grant delete on halodb.vw_gom_pdf_annotations to halo;

grant insert on halodb.vw_gom_pdf_annotations to halo;

grant select on halodb.vw_gom_pdf_annotations to halo with grant option;

grant select on halodb.vw_gom_pdf_annotations to interface_datamart with grant option;

grant update on halodb.vw_gom_pdf_annotations to halo;

