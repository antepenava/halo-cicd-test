-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329948577 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\synonyms\table_ddl_metadata.sql
-- sqlcl_snapshot src/database/interface_datamart/synonyms/table_ddl_metadata.sql:null:ef40fd0d47174b52d831bdeae5068813a73fe20e:create

create or replace editionable synonym interface_datamart.table_ddl_metadata for halodb.table_ddl_metadata;

