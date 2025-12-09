-- liquibase formatted sql
-- changeset HALODB:1764329199202 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_soc_term_soc_name_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_soc_term_soc_name_u.sql:null:4828a5538724c374570d779a2853877aece4f25f:create

create index halodb.idx_meddra_soc_term_soc_name_u on
    halodb.meddra_soc_term ( upper(soc_name) );

