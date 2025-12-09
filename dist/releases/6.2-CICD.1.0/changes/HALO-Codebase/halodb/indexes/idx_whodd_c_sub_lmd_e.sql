-- liquibase formatted sql
-- changeset HALODB:1764329275674 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_sub_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_sub_lmd_e.sql:null:1c5296606c749194b04c260bdc8b6ed7cb0c60c7:create

create index halodb.idx_whodd_c_sub_lmd_e on
    halodb.whodd_c_substance (
        last_modified_date,
        entity_id
    );

