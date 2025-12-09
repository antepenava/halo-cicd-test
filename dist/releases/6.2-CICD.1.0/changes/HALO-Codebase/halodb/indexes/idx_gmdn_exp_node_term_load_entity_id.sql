-- liquibase formatted sql
-- changeset HALODB:1764329106046 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gmdn_exp_node_term_load_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gmdn_exp_node_term_load_entity_id.sql:null:07dbbfd84c72daf5383f87b409325d2316b3acca:create

create index halodb.idx_gmdn_exp_node_term_load_entity_id on
    halodb.gmdn_exp_node_term_load (
        entity_id
    );

