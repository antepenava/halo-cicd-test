-- liquibase formatted sql
-- changeset HALO:1764328973971 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_pdf_annotation_extracts.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_pdf_annotation_extracts.sql:null:c94d4280a886ef146c4bad424d5958d6ca400e73:create

create or replace editionable synonym halo.gom_pdf_annotation_extracts for halodb.vw_gom_pdf_annotation_extracts;

