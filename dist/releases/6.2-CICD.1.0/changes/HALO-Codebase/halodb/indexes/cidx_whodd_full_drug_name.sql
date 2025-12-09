-- liquibase formatted sql
-- changeset HALODB:1764329095582 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\cidx_whodd_full_drug_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/cidx_whodd_full_drug_name.sql:null:678d4d903e27a0ce121b630e88f5eab5511c3b3e:create

create index halodb.cidx_whodd_full_drug_name on
    halodb.whodd_c_full (
        drug_name
    )
        indextype is ctxsys.context;

