-- liquibase formatted sql
-- changeset HALO:1764328974043 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_pdf_annotations.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_pdf_annotations.sql:null:fe4dfdc9b13f81b75ef33ffde01b7459eb9d9d9a:create

create or replace editionable synonym halo.gom_pdf_annotations for halodb.vw_gom_pdf_annotations;

