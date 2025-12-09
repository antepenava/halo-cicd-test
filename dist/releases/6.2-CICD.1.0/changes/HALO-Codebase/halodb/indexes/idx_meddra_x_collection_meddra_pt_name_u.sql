-- liquibase formatted sql
-- changeset HALODB:1764329202247 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_x_collection_meddra_pt_name_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_x_collection_meddra_pt_name_u.sql:null:fa43b7293c54a4b8ce116b4ada19cae441b49d6e:create

create index halodb.idx_meddra_x_collection_meddra_pt_name_u on
    halodb.meddra_x_collection ( upper(meddra_pt_name) );

