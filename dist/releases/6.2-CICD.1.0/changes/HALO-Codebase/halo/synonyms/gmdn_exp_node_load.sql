-- liquibase formatted sql
-- changeset HALO:1764328961070 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gmdn_exp_node_load.sql
-- sqlcl_snapshot src/database/halo/synonyms/gmdn_exp_node_load.sql:null:b7cc7f647cec18739212a17885485bd3f1577cee:create

create or replace editionable synonym halo.gmdn_exp_node_load for halodb.vw_gmdn_exp_node_load;

