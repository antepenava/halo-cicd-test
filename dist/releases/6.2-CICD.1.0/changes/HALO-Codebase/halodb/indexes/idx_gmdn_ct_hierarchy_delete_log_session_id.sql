-- liquibase formatted sql
-- changeset HALODB:1764329105428 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gmdn_ct_hierarchy_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gmdn_ct_hierarchy_delete_log_session_id.sql:null:4eb350cb369ff1067672c304135d1d14fbebc170:create

create index halodb.idx_gmdn_ct_hierarchy_delete_log_session_id on
    halodb.gmdn_ct_hierarchy_delete_log (
        session_id
    );

