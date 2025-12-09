-- liquibase formatted sql
-- changeset HALODB:1764329143045 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_search_configuration_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_search_configuration_last_modified_date.sql:null:64e8724891516df7c323a2dbb8044afb7e6e585b:create

create index halodb.idx_gom_search_configuration_last_modified_date on
    halodb.gom_search_configuration (
        last_modified_date
    );

