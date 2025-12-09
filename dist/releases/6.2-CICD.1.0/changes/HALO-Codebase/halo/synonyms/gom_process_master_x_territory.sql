-- liquibase formatted sql
-- changeset HALO:1764328975404 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_process_master_x_territory.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_process_master_x_territory.sql:null:217121dca1ce2e619488afe7cf59dd1fe51c1201:create

create or replace editionable synonym halo.gom_process_master_x_territory for halodb.vw_gom_process_master_x_territory;

