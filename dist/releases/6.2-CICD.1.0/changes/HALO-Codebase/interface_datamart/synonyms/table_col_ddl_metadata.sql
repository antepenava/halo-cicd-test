-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329948504 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\synonyms\table_col_ddl_metadata.sql
-- sqlcl_snapshot src/database/interface_datamart/synonyms/table_col_ddl_metadata.sql:null:3d6dcbb7fdbd38f7e3de9fb2bf6a9d4d0ca5d93a:create

create or replace editionable synonym interface_datamart.table_col_ddl_metadata for halodb.table_col_ddl_metadata;

