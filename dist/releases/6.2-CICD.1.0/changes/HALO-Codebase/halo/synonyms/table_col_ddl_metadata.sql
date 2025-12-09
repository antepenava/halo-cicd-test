-- liquibase formatted sql
-- changeset HALO:1764329000832 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\table_col_ddl_metadata.sql
-- sqlcl_snapshot src/database/halo/synonyms/table_col_ddl_metadata.sql:null:d2cb80ea7090db32030aba933c9da0cd5f27cd82:create

create or replace editionable synonym halo.table_col_ddl_metadata for halodb.vw_table_col_ddl_metadata;

