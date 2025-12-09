-- liquibase formatted sql
-- changeset halodb:1764246564371 stripComments:false  logicalFilePath:HALO-Codebase\halodb\comments\gom_attachment.sql
-- sqlcl_snapshot src/database/halodb/comments/gom_attachment.sql:null:2ae4862975e94314d52ad94f6441c1d7ead47df6:create

comment on column halodb.gom_attachment.file_size is
    'File size in bytes';

