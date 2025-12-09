-- liquibase formatted sql
-- changeset HALODB:1764329105332 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gmdn_ct_hierarchy_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gmdn_ct_hierarchy_delete_log_deleted_timestamp.sql:null:ccf1c40d90f152247d1747e31360907c1ae69d53:create

create index halodb.idx_gmdn_ct_hierarchy_delete_log_deleted_timestamp on
    halodb.gmdn_ct_hierarchy_delete_log (
        deleted_timestamp
    );

