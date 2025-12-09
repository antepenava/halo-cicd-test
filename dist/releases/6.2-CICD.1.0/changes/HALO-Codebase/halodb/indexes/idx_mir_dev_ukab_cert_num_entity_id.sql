-- liquibase formatted sql
-- changeset HALODB:1764329206233 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_dev_ukab_cert_num_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_dev_ukab_cert_num_entity_id.sql:null:f1ac34372f467e845398b0dd327b360092da40d8:create

create index halodb.idx_mir_dev_ukab_cert_num_entity_id on
    halodb.mir_dev_ukab_cert_num (
        entity_id
    );

