-- liquibase formatted sql
-- changeset HALODB:1764329093889 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\cidx_meddra_full_pt_name_simplified.sql
-- sqlcl_snapshot src/database/halodb/indexes/cidx_meddra_full_pt_name_simplified.sql:null:55d44c0fee36fd7c6f9710f1f18b4581aef10ea9:create

create index halodb.cidx_meddra_full_pt_name_simplified on
    halodb.meddra_full (
        pt_name_simplified
    )
        indextype is ctxsys.context;

