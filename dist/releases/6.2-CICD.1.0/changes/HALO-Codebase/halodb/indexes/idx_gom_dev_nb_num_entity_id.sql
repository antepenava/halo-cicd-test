-- liquibase formatted sql
-- changeset HALODB:1764329113784 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_dev_nb_num_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_dev_nb_num_entity_id.sql:null:421b46810830e519feed406933c2feb786a60cb4:create

create index halodb.idx_gom_dev_nb_num_entity_id on
    halodb.gom_dev_nb_num (
        entity_id
    );

