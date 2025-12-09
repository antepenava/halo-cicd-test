-- liquibase formatted sql
-- changeset HALODB:1764329205854 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_dev_nb_id_num_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_dev_nb_id_num_entity_id.sql:null:bd1893735b9af6f4d053cd08d3940ad75a942381:create

create index halodb.idx_mir_dev_nb_id_num_entity_id on
    halodb.mir_dev_nb_id_num (
        entity_id
    );

