-- liquibase formatted sql
-- changeset HALODB:1764329151302 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gpm_wf_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gpm_wf_id.sql:null:c61b2cda18a35bf542fa6f586fe4aa53a0472f8b:create

create index halodb.idx_gpm_wf_id on
    halodb.gom_process_master (
        master_wf_id
    );

