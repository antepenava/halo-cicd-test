-- liquibase formatted sql
-- changeset HALODB:1764329195187 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_smq_config_smq_name_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_smq_config_smq_name_u.sql:null:0037c246a5f10363ad9afabd80f2ead4b9a84990:create

create index halodb.idx_meddra_smq_config_smq_name_u on
    halodb.meddra_smq_config ( upper(smq_name) );

