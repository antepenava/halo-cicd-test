-- liquibase formatted sql
-- changeset HALO:1764329000891 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\table_ddl_metadata.sql
-- sqlcl_snapshot src/database/halo/synonyms/table_ddl_metadata.sql:null:f2a4e1684e23b871ae132828ec7b6f6de1356d89:create

create or replace editionable synonym halo.table_ddl_metadata for halodb.vw_table_ddl_metadata;

