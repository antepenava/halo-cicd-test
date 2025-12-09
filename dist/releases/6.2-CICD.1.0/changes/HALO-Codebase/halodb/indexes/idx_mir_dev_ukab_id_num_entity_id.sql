-- liquibase formatted sql
-- changeset HALODB:1764329206703 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_dev_ukab_id_num_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_dev_ukab_id_num_entity_id.sql:null:007a94710f8208a7f1c66cc49c9afcc929a33b39:create

create index halodb.idx_mir_dev_ukab_id_num_entity_id on
    halodb.mir_dev_ukab_id_num (
        entity_id
    );

