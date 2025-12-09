-- liquibase formatted sql
-- changeset HALODB:1764329205463 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_dev_nb_cert_num_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_dev_nb_cert_num_entity_id.sql:null:1690d0e6d16f268794a293d3dec572ace6187ead:create

create index halodb.idx_mir_dev_nb_cert_num_entity_id on
    halodb.mir_dev_nb_cert_num (
        entity_id
    );

