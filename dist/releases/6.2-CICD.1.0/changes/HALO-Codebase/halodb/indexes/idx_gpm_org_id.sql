-- liquibase formatted sql
-- changeset HALODB:1764329150862 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gpm_org_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gpm_org_id.sql:null:962d76869828e6b41502a98689d3b18107afa8bb:create

create index halodb.idx_gpm_org_id on
    halodb.gom_process_master (
        master_orgentity_id
    );

