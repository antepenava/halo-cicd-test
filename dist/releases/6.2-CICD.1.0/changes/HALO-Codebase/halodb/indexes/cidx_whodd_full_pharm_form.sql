-- liquibase formatted sql
-- changeset HALODB:1764329095840 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\cidx_whodd_full_pharm_form.sql
-- sqlcl_snapshot src/database/halodb/indexes/cidx_whodd_full_pharm_form.sql:null:566f48bc6c2d83ecd5c8aff490d34f5bbf4af97b:create

create index halodb.cidx_whodd_full_pharm_form on
    halodb.whodd_c_full (
        pharm_form
    )
        indextype is ctxsys.context;

