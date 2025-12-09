-- liquibase formatted sql
-- changeset halodb:1764246564634 stripComments:false  logicalFilePath:HALO-Codebase\halodb\comments\gom_pdf_annotations.sql
-- sqlcl_snapshot src/database/halodb/comments/gom_pdf_annotations.sql:null:845af1b7f24688550958dbd55f9a7c94a36ed5cb:create

comment on column halodb.gom_pdf_annotations.metadata_status is
    '''Is source'', ''Is source - unknown document'', ''Master ID not found'', ''Successful recognition'', ''Value not recognized''';

comment on column halodb.gom_pdf_annotations.source is
    '''Lambda'', ''Metadata''';

