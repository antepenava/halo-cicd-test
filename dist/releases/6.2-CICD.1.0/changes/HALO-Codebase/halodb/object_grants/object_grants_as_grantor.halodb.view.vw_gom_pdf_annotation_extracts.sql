-- liquibase formatted sql
-- changeset HALODB:1764246581744 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_pdf_annotation_extracts.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_pdf_annotation_extracts.sql:null:0a0ad27095811bf9a4d07f426788712d9a12a700:create

grant delete on halodb.vw_gom_pdf_annotation_extracts to halo;

grant insert on halodb.vw_gom_pdf_annotation_extracts to halo;

grant select on halodb.vw_gom_pdf_annotation_extracts to halo with grant option;

grant select on halodb.vw_gom_pdf_annotation_extracts to interface_datamart with grant option;

grant update on halodb.vw_gom_pdf_annotation_extracts to halo;

