-- liquibase formatted sql
-- changeset HALODB:1764329093509 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\cidx_meddra_full_hlgt_name_simplified.sql
-- sqlcl_snapshot src/database/halodb/indexes/cidx_meddra_full_hlgt_name_simplified.sql:null:df4bb000c4db96b328e35c08351cac4b7eb7b4a6:create

create index halodb.cidx_meddra_full_hlgt_name_simplified on
    halodb.meddra_full (
        hlgt_name_simplified
    )
        indextype is ctxsys.context;

