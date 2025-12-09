-- liquibase formatted sql
-- changeset HALO:1764328960932 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gmdn_ct_x_term.sql
-- sqlcl_snapshot src/database/halo/synonyms/gmdn_ct_x_term.sql:null:4980323fcd268ad10ca6fdf013b0bae3008533bf:create

create or replace editionable synonym halo.gmdn_ct_x_term for halodb.vw_gmdn_ct_x_term;

