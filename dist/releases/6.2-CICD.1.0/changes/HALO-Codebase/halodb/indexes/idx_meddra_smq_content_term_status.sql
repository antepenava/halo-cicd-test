-- liquibase formatted sql
-- changeset HALODB:1764329196261 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_smq_content_term_status.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_smq_content_term_status.sql:null:adc4457cd17187e3acc2bfd56bab858f8211a28c:create

create index halodb.idx_meddra_smq_content_term_status on
    halodb.meddra_smq_content (
        term_status
    );

