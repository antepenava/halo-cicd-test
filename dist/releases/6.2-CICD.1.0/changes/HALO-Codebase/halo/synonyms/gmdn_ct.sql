-- liquibase formatted sql
-- changeset HALO:1764328960623 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gmdn_ct.sql
-- sqlcl_snapshot src/database/halo/synonyms/gmdn_ct.sql:null:93df5e3cec355e086f45154776744e6841468a3f:create

create or replace editionable synonym halo.gmdn_ct for halodb.vw_gmdn_ct;

