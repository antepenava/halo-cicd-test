-- liquibase formatted sql
-- changeset HALODB:1764329142793 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_search_configuration_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_search_configuration_delete_log_deleted_timestamp.sql:null:878cc7dd811a461e5dc77c992dbc679660eebec0:create

create index halodb.idx_gom_search_configuration_delete_log_deleted_timestamp on
    halodb.gom_search_configuration_delete_log (
        deleted_timestamp
    );

