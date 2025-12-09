-- liquibase formatted sql
-- changeset HALODB:1764329095519 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\cidx_whodd_full_country_tokens.sql
-- sqlcl_snapshot src/database/halodb/indexes/cidx_whodd_full_country_tokens.sql:null:92b816a252ae8dced854a91bc8ec08f50562136a:create

create index halodb.cidx_whodd_full_country_tokens on
    halodb.whodd_c_full (
        country_tokens
    )
        indextype is ctxsys.context;

