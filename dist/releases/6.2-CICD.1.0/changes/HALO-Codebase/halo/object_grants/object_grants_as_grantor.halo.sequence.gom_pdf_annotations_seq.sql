-- liquibase formatted sql
-- changeset HALO:1764246134503 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_pdf_annotations_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_pdf_annotations_seq.sql:null:7726ce1b8c1725af5dd9001ad0203195de08cf11:create

grant select on halo.gom_pdf_annotations_seq to halodb;

