-- liquibase formatted sql
-- changeset HALODB:1764329285569 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_sdg_group_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_sdg_group_id.sql:null:53e099a98452664e19a0743ccfd14cae3ec2b86a:create

create index halodb.idx_whodd_sdg_group_id on
    halodb.whodd_sdg (
        group_id
    );

