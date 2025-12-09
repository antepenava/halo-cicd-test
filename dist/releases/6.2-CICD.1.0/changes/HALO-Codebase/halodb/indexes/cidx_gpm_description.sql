-- liquibase formatted sql
-- changeset HALODB:1764329092804 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\cidx_gpm_description.sql
-- sqlcl_snapshot src/database/halodb/indexes/cidx_gpm_description.sql:null:55a7285410e6cc4283178200761a8179017e78b1:create

create index halodb.cidx_gpm_description on
    halodb.gom_process_master (
        master_description
    )
        indextype is ctxsys.context;

