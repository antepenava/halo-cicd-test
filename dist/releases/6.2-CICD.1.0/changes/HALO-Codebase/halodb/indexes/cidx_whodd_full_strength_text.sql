-- liquibase formatted sql
-- changeset HALODB:1764329096027 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\cidx_whodd_full_strength_text.sql
-- sqlcl_snapshot src/database/halodb/indexes/cidx_whodd_full_strength_text.sql:null:1e0eefb4b523e9eb4140ca8382612290c1c595d6:create

create index halodb.cidx_whodd_full_strength_text on
    halodb.whodd_c_full (
        strength_text
    )
        indextype is ctxsys.context;

