-- liquibase formatted sql
-- changeset HALODB:1764329095382 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\cidx_whodd_full_atc_names.sql
-- sqlcl_snapshot src/database/halodb/indexes/cidx_whodd_full_atc_names.sql:null:87f198b6d9cb3ae3dc298b68b41fe9fc371233f5:create

create index halodb.cidx_whodd_full_atc_names on
    halodb.whodd_c_full (
        atc_names
    )
        indextype is ctxsys.context;

