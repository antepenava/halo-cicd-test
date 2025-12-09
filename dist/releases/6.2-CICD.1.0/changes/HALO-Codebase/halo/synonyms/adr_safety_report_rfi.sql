-- liquibase formatted sql
-- changeset HALO:1764328959570 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\adr_safety_report_rfi.sql
-- sqlcl_snapshot src/database/halo/synonyms/adr_safety_report_rfi.sql:null:29b642bf9f0ebcea2480c790366c085cf11ff608:create

create or replace editionable synonym halo.adr_safety_report_rfi for halodb.vw_adr_safety_report_rfi;

