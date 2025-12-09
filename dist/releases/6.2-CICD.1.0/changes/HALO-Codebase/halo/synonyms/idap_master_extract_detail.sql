-- liquibase formatted sql
-- changeset HALO:1764328982067 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\idap_master_extract_detail.sql
-- sqlcl_snapshot src/database/halo/synonyms/idap_master_extract_detail.sql:null:c44a6ce81d8a9bae3cbb960610c30642cacd8c29:create

create or replace editionable synonym halo.idap_master_extract_detail for halodb.vw_idap_master_extract_detail;

