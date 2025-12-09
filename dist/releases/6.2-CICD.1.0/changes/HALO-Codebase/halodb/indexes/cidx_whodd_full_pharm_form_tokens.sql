-- liquibase formatted sql
-- changeset HALODB:1764329095897 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\cidx_whodd_full_pharm_form_tokens.sql
-- sqlcl_snapshot src/database/halodb/indexes/cidx_whodd_full_pharm_form_tokens.sql:null:c46c500139c30c84693955bc976fd023580f21ac:create

create index halodb.cidx_whodd_full_pharm_form_tokens on
    halodb.whodd_c_full (
        pharm_form_tokens
    )
        indextype is ctxsys.context;

