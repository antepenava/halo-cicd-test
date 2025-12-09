-- liquibase formatted sql
-- changeset HALODB:1764329105990 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gmdn_exp_node_load_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gmdn_exp_node_load_entity_id.sql:null:b2b583f4797df752903f4c3c8e3cdbdf34f4f9b1:create

create index halodb.idx_gmdn_exp_node_load_entity_id on
    halodb.gmdn_exp_node_load (
        entity_id
    );

