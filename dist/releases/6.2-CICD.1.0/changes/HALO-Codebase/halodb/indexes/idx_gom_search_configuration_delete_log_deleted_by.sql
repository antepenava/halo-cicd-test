-- liquibase formatted sql
-- changeset HALODB:1764329142659 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_search_configuration_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_search_configuration_delete_log_deleted_by.sql:null:9e62a7ab04752f4b091b7cc851eaf2c016aec21e:create

create index halodb.idx_gom_search_configuration_delete_log_deleted_by on
    halodb.gom_search_configuration_delete_log (
        deleted_by
    );

