-- liquibase formatted sql
-- changeset HALO:1764328960999 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gmdn_ct_x_term_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gmdn_ct_x_term_delete_log.sql:null:221f6627dd3e1c55650dbe8fe7a516fe9f713c5c:create

create or replace editionable synonym halo.gmdn_ct_x_term_delete_log for halodb.vw_gmdn_ct_x_term_delete_log;

