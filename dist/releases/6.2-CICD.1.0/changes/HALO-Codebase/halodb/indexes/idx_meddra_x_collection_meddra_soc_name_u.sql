-- liquibase formatted sql
-- changeset HALODB:1764329202439 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_x_collection_meddra_soc_name_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_x_collection_meddra_soc_name_u.sql:null:d5a6769b3db67c1905daf9861191eaa3cab03a1a:create

create index halodb.idx_meddra_x_collection_meddra_soc_name_u on
    halodb.meddra_x_collection ( upper(meddra_soc_name) );

