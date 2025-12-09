-- liquibase formatted sql
-- changeset HALO:1764328982003 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\idap_master_extract.sql
-- sqlcl_snapshot src/database/halo/synonyms/idap_master_extract.sql:null:ac55002efea364c09efcba67fd81218d2eee1e9b:create

create or replace editionable synonym halo.idap_master_extract for halodb.vw_idap_master_extract;

