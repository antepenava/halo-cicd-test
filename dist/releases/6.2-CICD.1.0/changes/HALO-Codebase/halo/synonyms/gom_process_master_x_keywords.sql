-- liquibase formatted sql
-- changeset HALO:1764328975050 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_process_master_x_keywords.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_process_master_x_keywords.sql:null:9477d7b510ba98d8cd7f078336ac0a379af08a99:create

create or replace editionable synonym halo.gom_process_master_x_keywords for halodb.vw_gom_process_master_x_keywords;

