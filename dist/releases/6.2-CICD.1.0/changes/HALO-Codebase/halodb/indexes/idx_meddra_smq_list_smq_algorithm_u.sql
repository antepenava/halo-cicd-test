-- liquibase formatted sql
-- changeset HALODB:1764329196831 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_smq_list_smq_algorithm_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_smq_list_smq_algorithm_u.sql:null:56d0c56510fdecc2ca5594271b41fea16eb2534f:create

create index halodb.idx_meddra_smq_list_smq_algorithm_u on
    halodb.meddra_smq_list ( upper(smq_algorithm) );

