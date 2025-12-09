-- liquibase formatted sql
-- changeset HALODB:1764329197503 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_smq_list_status_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_smq_list_status_u.sql:null:c6e7b83624b3452383ff64fe3fb18f62b809472a:create

create index halodb.idx_meddra_smq_list_status_u on
    halodb.meddra_smq_list ( upper(status) );

