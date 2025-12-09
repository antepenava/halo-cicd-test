-- liquibase formatted sql
-- changeset HALODB:1764329105233 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gmdn_ct_hierarchy_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gmdn_ct_hierarchy_delete_log_deleted_by.sql:null:9dd42215dd702af4d9b8e450de737d1516945c3e:create

create index halodb.idx_gmdn_ct_hierarchy_delete_log_deleted_by on
    halodb.gmdn_ct_hierarchy_delete_log (
        deleted_by
    );

