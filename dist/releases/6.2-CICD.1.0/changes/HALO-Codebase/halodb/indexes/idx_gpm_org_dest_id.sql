-- liquibase formatted sql
-- changeset HALODB:1764329150810 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gpm_org_dest_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gpm_org_dest_id.sql:null:500c7639d20295dc7db8d7a748c452fb046414b0:create

create index halodb.idx_gpm_org_dest_id on
    halodb.gom_process_master (
        master_orgentity_dest_id
    );

