-- liquibase formatted sql
-- changeset HALO:1764328972537 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_master_action.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_master_action.sql:null:7a4ccd2e6502c32eb9b720268c7ee881f84f92b8:create

create or replace editionable synonym halo.gom_master_action for halodb.vw_gom_master_action;

