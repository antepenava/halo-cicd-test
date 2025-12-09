-- liquibase formatted sql
-- changeset HALODB:1764329092881 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\cidx_gpm_title.sql
-- sqlcl_snapshot src/database/halodb/indexes/cidx_gpm_title.sql:null:cd9f9cb7c40e731504fba4319172ca1dfc0b7659:create

create index halodb.cidx_gpm_title on
    halodb.gom_process_master (
        master_title
    )
        indextype is ctxsys.context;

