-- liquibase formatted sql
-- changeset HALODB:1764329183037 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_intl_ord_soc_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_intl_ord_soc_code.sql:null:97d360148e832fa0644120413c64ffd9fa5cd391:create

create index halodb.idx_meddra_intl_ord_soc_code on
    halodb.meddra_intl_ord (
        soc_code
    );

