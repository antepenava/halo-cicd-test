-- liquibase formatted sql
-- changeset HALODB:1764329175143 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_master_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_master_id.sql:null:cfbb7f84dbeb90e402c5352a2206d3583cd30abc:create

create index halodb.idx_master_id on
    halodb.gom_safety_topic (
        master_id
    );

