-- liquibase formatted sql
-- changeset HALODB:1764329177872 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hierarchy_hlgt_name_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hierarchy_hlgt_name_u.sql:null:8f889e97e818bccbf974094c48a973f7454704f8:create

create index halodb.idx_meddra_hierarchy_hlgt_name_u on
    halodb.meddra_hierarchy ( upper(hlgt_name) );

