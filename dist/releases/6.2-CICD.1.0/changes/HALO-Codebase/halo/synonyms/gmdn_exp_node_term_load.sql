-- liquibase formatted sql
-- changeset HALO:1764328961191 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gmdn_exp_node_term_load.sql
-- sqlcl_snapshot src/database/halo/synonyms/gmdn_exp_node_term_load.sql:null:d87f84c68d536660f2e96821790480f7c9a9d80c:create

create or replace editionable synonym halo.gmdn_exp_node_term_load for halodb.vw_gmdn_exp_node_term_load;

