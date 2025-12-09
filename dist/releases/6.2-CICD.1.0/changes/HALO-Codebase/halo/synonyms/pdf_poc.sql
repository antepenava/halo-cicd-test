-- liquibase formatted sql
-- changeset HALO:1764328999679 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\pdf_poc.sql
-- sqlcl_snapshot src/database/halo/synonyms/pdf_poc.sql:null:5ddb5dcd15419826301d097100678795443231f7:create

create or replace editionable synonym halo.pdf_poc for halodb.vw_pdf_poc;

