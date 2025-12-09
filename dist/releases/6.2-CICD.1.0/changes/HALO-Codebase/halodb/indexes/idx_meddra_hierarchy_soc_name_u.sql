-- liquibase formatted sql
-- changeset HALODB:1764329179232 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hierarchy_soc_name_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hierarchy_soc_name_u.sql:null:d1215d4c5a784000b2f0ccf0dfa54b391b49ab95:create

create index halodb.idx_meddra_hierarchy_soc_name_u on
    halodb.meddra_hierarchy ( upper(soc_name) );

