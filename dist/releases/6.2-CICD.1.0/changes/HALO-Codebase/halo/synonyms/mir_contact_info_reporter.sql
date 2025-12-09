-- liquibase formatted sql
-- changeset HALO:1764328988398 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_contact_info_reporter.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_contact_info_reporter.sql:null:0b63b5a140fb3c439eb2247c145809df231c3f3f:create

create or replace editionable synonym halo.mir_contact_info_reporter for halodb.vw_mir_contact_info_reporter;

