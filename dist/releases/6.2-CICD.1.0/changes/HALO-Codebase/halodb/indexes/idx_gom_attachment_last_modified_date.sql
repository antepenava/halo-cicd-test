-- liquibase formatted sql
-- changeset HALODB:1764329108983 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_attachment_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_attachment_last_modified_date.sql:null:b7b7110d6d3b65652b74794893d46aac60e4a0e5:create

create index halodb.idx_gom_attachment_last_modified_date on
    halodb.gom_attachment (
        last_modified_date
    );

