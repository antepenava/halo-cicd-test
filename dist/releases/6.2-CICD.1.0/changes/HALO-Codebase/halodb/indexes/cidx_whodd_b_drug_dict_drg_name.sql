-- liquibase formatted sql
-- changeset HALODB:1764329094526 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\cidx_whodd_b_drug_dict_drg_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/cidx_whodd_b_drug_dict_drg_name.sql:null:b0bdcc2853b4e075a8043552d56acf52f9626891:create

create index halodb.cidx_whodd_b_drug_dict_drg_name on
    halodb.whodd_b_drug_dict (
        drug_name
    )
        indextype is ctxsys.context;

