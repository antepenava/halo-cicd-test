-- liquibase formatted sql
-- changeset HALO:1764328962211 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_agreements_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_agreements_delete_log.sql:null:d9d97d5f032bab8933e3820703457753859e59c1:create

create or replace editionable synonym halo.gom_agreements_delete_log for halodb.vw_gom_agreements_delete_log;

